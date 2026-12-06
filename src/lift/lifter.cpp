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
			l3::string pname;
			if (pname.empty())
				pname = "a" + std::to_string(i);
			else
				pname = lname(LLVMGetValueName(param));
			
			LLVMTypeRef paramTy = LLVMTypeOf(param);
			if (LLVMGetTypeKind(paramTy) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(paramTy) == 64)
				fprintf(out, "hi%s: number, lo%s: number", pname.c(), pname.c());
			else
				fprintf(out, "%s: %s", pname.c(), liftType(paramTy).c());
		}
		fprintf(out, "): %s\n", liftType(LLVMGetReturnType(functy)).c());

		depth++;
		LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func);
		while (bb) {
			ssaBump = 0;

			LLVMValueRef insn = LLVMGetFirstInstruction(bb);
			while (insn) {
				indent();
				//fprintf(out, "--[[%s  ]] ", llstrvalue(insn).get());
				liftInsn(bb, insn);
				fputc('\n', out);
				insn = LLVMGetNextInstruction(insn);
			}
			bb = LLVMGetNextBasicBlock(bb);
		}
		depth--;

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
	case LLVMPointerTypeKind: return "mread(\"u32\", " + addr + ")"; break;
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
	case LLVMPointerTypeKind: s = "mwrite(\"u32\", " + addr + ", " + val + ")"; break;

	case LLVMArrayTypeKind: {
		uint32_t count = LLVMGetArrayLength(ty);
		LLVMTypeRef elty = LLVMGetElementType(ty);
		uint64_t elsz = LLVMABISizeOfType(dl, elty);

		fprintf(out, "local _vmwritetmp = %s\n", val.c());
		fprintf(out, "for i = 1, %u do ", count);
		vmwrite( elty, sign, addr + " + (i - 1) * " + l3::string(std::to_string(elsz).c_str()), "_vmwritetmp[i]");
		fprintf(out, " end");
		return;
	}

	default: s = l3::string("-- cant write ") + llstrtype(ty).get(); break;
	}

	fputs(s, out);
}
