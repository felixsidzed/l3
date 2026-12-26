#include "lifter.h"

#include <llvm-c/Core.h>
#include <llvm-c/Types.h>
#include <llvm-c/Target.h>

#include "llutil.h"

void Lifter::liftModule(LLVMModuleRef M) {
	fputs("--!native\n--!optimize 2\n\ntype ptr = number\n\n", out);

	dl = LLVMGetModuleDataLayout(M);

	LLVMValueRef g = LLVMGetFirstGlobal(M);
	while (g) {
		LLVMValueRef init = LLVMGetInitializer(g);
		LLVMTypeRef ty = LLVMGlobalGetValueType(g);
		const l3::string& name = lname(LLVMGetValueName(g));

		if (LLVMGetLinkage(g) == LLVMPrivateLinkage || LLVMGetLinkage(g) == LLVMInternalLinkage) {
			uint64_t size = LLVMABISizeOfType(dl, ty);
			uint32_t alignment = LLVMABIAlignmentOfType(dl, ty);

			mglobalsBump = (mglobalsBump + alignment - 1) & ~(alignment - 1);

			fprintf(out, "-- %s\n", llstrvalue(g).get());
			fprintf(out, "local %s = _mglobals + %lu\n", name.c(), mglobalsBump);

			if (init) {
				vmwrite(ty, false, name, liftValue(init));
				fputc('\n', out);
			}

			mglobalsBump += size;
		} else {
			if (init && LLVMGetLinkage(g) != LLVMExternalLinkage) {
				fprintf(out, "-- %s\n", llstrvalue(g).get());
				fprintf(out, "%s = %s\n", name.c(), liftValue(init).c());
			}
		}
		g = LLVMGetNextGlobal(g);
	}
	fputc('\n', out);

	LLVMValueRef func = LLVMGetFirstFunction(M);
	while (func) {
		if (!LLVMGetFirstBasicBlock(func)) {
			func = LLVMGetNextFunction(func);
			continue;
		}

		LLVMTypeRef functy = LLVMGlobalGetValueType(func);
		const l3::string& name = lname(LLVMGetValueName(func));

		fprintf(out, "-- %s\n", llstrtype(functy).get());
		fprintf(out, "function %s(", name.c());

		uint32_t count = LLVMCountParams(func);
		for (uint32_t i = 0; i < count; i++) {
			if (i) fputs(", ", out);

			LLVMValueRef param = LLVMGetParam(func, i);
			l3::string pname = lname(LLVMGetValueName(param));
			if (pname.empty())
				pname = "a" + std::to_string(i);
			
			LLVMTypeRef paramTy = LLVMTypeOf(param);
			if (LLVMGetTypeKind(paramTy) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(paramTy) == 64)
				fprintf(out, "hi%s: number, lo%s: number", pname.c(), pname.c());
			else
				fprintf(out, "%s: %s", pname.c(), liftType(paramTy).c());
		}
		fprintf(out, "): %s\n", liftType(LLVMGetReturnType(functy)).c());

		depth++; {
			ssaBump = 0;
			loops.clear();
			blocks.clear();
			emitted.clear();

			// TODD: prob move from ssaBump/ssavar w this new botswanna h00d discovery
			indent();
			fprintf(out, "local ");
			for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb; bb = LLVMGetNextBasicBlock(bb)) {
				for (LLVMValueRef insn = LLVMGetFirstInstruction(bb); insn; insn = LLVMGetNextInstruction(insn)) {
					if (LLVMGetTypeKind(LLVMTypeOf(insn)) != LLVMVoidTypeKind) {
						if (ssaBump) fprintf(out, ", ");
						fprintf(out, "v%u: %s", ssavar(insn), liftType(LLVMTypeOf(insn)).c());
					}
				}
			}
			fputc('\n', out);
			ssaBump = 0;

			l3::vector<uint32_t> next;
			l3::vector<LLVMBasicBlockRef> post;
			l3::vector<LLVMBasicBlockRef> stack;

			LLVMBasicBlockRef entry = LLVMGetEntryBasicBlock(func);
			bbIndex[entry] = 0;
			stack.push(entry);
			next.push(0);

			while (stack.size) {
				LLVMBasicBlockRef top = stack[stack.size - 1];
				uint32_t i = next[next.size - 1];

				if (i < nsucc(top)) {
					next[next.size - 1]++;

					LLVMBasicBlockRef s = succ(top, i);
					if (!bbIndex.find(s)) {
						bbIndex[s] = 0;
						stack.push(s);
						next.push(0);
					}
				} else {
					post.push(top);
					stack.pop();
					next.pop();
				}
			}

			for (uint32_t k = post.size; k > 0; k--) {
				bbIndex[post[k - 1]] = (uint32_t)blocks.size;
				blocks.push(post[k - 1]);
				emitted.push(false);
			}

			for (uint32_t i = 0; i < blocks.size; i++) {
				for (LLVMValueRef phi = LLVMGetFirstInstruction(blocks[i]); phi && LLVMGetInstructionOpcode(phi) == LLVMPHI; phi = LLVMGetNextInstruction(phi)) {
					uint32_t id = ssavar(phi);
					indent();
					if (is64(LLVMTypeOf(phi)))
						fprintf(out, "local v%ulo: number, v%uhi: number\n", id, id);
					else
						fprintf(out, "local v%u: %s\n", id, liftType(LLVMTypeOf(phi)).c());
				}
			}

			emitRegion(blocks[0], nullptr, true);
		} depth--;

		fprintf(out, "end\n_functab[%u] = %s\nmwrite(\"u32\", _mfunctab + %lu, %u)\n\n", functabBump, name.c(), mfunctabBump, functabBump);
		mfunctabBump += 4;
		functabBump++;

		func = LLVMGetNextFunction(func);
	}
}

l3::string Lifter::vmread(LLVMTypeRef ty, bool sign, const l3::string& addr) {
	switch (LLVMGetTypeKind(ty)) {
	case LLVMIntegerTypeKind: {
		uint32_t bits = LLVMGetIntTypeWidth(ty);
		const l3::string& prefix = sign ? 'i' : 'u';

		switch (bits) {
		case 1: case 8: return "mread(\"" + prefix + "8\", " + addr + ")"; break;
		case 16: return "mread(\"" + prefix + "16\", " + addr + ")"; break;
		case 32: return "mread(\"" + prefix + "32\", " + addr + ")"; break;
		case 64: return "mread(\"" + prefix + "64\", " + addr + ")"; break;
		default: break;
		}
	} break;

	case LLVMHalfTypeKind:
	case LLVMFloatTypeKind: return "mread(\"f32\", " + addr + ")"; break;
	case LLVMDoubleTypeKind: return "mread(\"f64\", " + addr + ")"; break;
	case LLVMPointerTypeKind: return "mread(\"ptr\", " + addr + ")"; break;
	default:
		break;
	}

	return "nil";
}

void Lifter::vmwrite(LLVMTypeRef ty, bool sign, const l3::string& addr, const l3::string& val) {
	l3::string s;
	switch (LLVMGetTypeKind(ty)) {
	case LLVMIntegerTypeKind: {
		uint32_t bits = LLVMGetIntTypeWidth(ty);
		const l3::string& prefix = sign ? 'i' : 'u';

		switch (bits) {
		case 1:
		case 8: s = "mwrite(\"" + prefix + "8\", " + addr + ", " + val + ")"; break;
		case 16: s = "mwrite(\"" + prefix + "16\", " + addr + ", " + val + ")"; break;
		case 32: s = "mwrite(\"" + prefix + "32\", " + addr + ", " + val + ")"; break;
		case 64: s = "mwrite(\"" + prefix + "64\", " + addr + ", " + val + ")"; break;
		default: break;
		}
	} break;

	case LLVMHalfTypeKind:
	case LLVMFloatTypeKind: s = "mwrite(\"f32\", " + addr + ", " + val + ")"; break;
	case LLVMDoubleTypeKind: s = "mwrite(\"f64\", " + addr + ", " + val + ")"; break;
	case LLVMPointerTypeKind: s = "mwrite(\"ptr\", " + addr + ", " + val + ")"; break;

	case LLVMArrayTypeKind: {
		uint32_t count = LLVMGetArrayLength(ty);
		LLVMTypeRef elty = LLVMGetElementType(ty);
		uint64_t elsz = LLVMABISizeOfType(dl, elty);

		fprintf(out, "local _vmwritetmp = %s\n", val.c());
		fprintf(out, "for i = 1, %u do ", count);
		if (LLVMGetTypeKind(elty) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(elty) == 64) {
			vmwrite(LLVMInt32TypeInContext(LLVMGetTypeContext(elty)), sign, addr + " + (i - 1) * " + l3::string(std::to_string(elsz).c_str()), "_vmwritetmp[i * 2 - 1]");
			vmwrite(LLVMInt32TypeInContext(LLVMGetTypeContext(elty)), sign, addr + " + (i - 1) * " + l3::string(std::to_string(elsz).c_str()) + " + 4", "_vmwritetmp[i * 2]");
		} else {
			vmwrite(elty, sign, addr + " + (i - 1) * " + l3::string(std::to_string(elsz).c_str()), "_vmwritetmp[i]");
		}
		fprintf(out, " end");
		return;
	}

	default: s = l3::string("-- cant write ") + llstrtype(ty).get(); break;
	}

	fputs(s, out);
}
