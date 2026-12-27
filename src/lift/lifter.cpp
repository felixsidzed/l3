#include "lifter.h"

#include <llvm-c/Core.h>
#include <llvm-c/Types.h>
#include <llvm-c/Target.h>

#include "llutil.h"

void Lifter::liftModule(LLVMModuleRef M) {
	fputs("--!native\n--!optimize 2\n\ntype ptr = number\n\n", out);

	dl = LLVMGetModuleDataLayout(M);

	for (LLVMValueRef f = LLVMGetFirstFunction(M); f; f = LLVMGetNextFunction(f)) {
		if (funcIds.find(fname(f)))
			continue;
		size_t len;
		if (strncmp(LLVMGetValueName2(f, &len), "llvm.", 5))
			funcIds[fname(f)] = functabBump++;
	}

	for (LLVMValueRef g = LLVMGetFirstGlobal(M); g; g = LLVMGetNextGlobal(g)) {
		if (!LLVMGetInitializer(g)) continue;

		LLVMTypeRef ty = LLVMGlobalGetValueType(g);
		uint32_t alignment = LLVMABIAlignmentOfType(dl, ty);
		mglobalsBump = (mglobalsBump + alignment - 1) & ~(alignment - 1);

		bool local = LLVMGetLinkage(g) == LLVMPrivateLinkage || LLVMGetLinkage(g) == LLVMInternalLinkage;
		fprintf(out, "%s%s = _mglobals + %lu\n", local ? "local " : "", lname(LLVMGetValueName(g)).c(), mglobalsBump);
		mglobalsBump += LLVMABISizeOfType(dl, ty);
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

		fprintf(out, "-- %s\n", llstrtype(functy).c());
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
				fprintf(out, "lo%s: number, hi%s: number", pname.c(), pname.c());
			else
				fprintf(out, "%s: %s", pname.c(), liftType(paramTy).c());
		}
		if (LLVMIsFunctionVarArg(functy)) {
			if (count)
				fputs(", ", out);
			fputs("...", out);
		}
		fprintf(out, "): %s\n", liftType(LLVMGetReturnType(functy)).c());

		depth++; {
			ssaBump = 0;
			loops.clear();
			blocks.clear();
			emitted.clear();

			for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb; bb = LLVMGetNextBasicBlock(bb)) {
				for (LLVMValueRef insn = LLVMGetFirstInstruction(bb); insn; insn = LLVMGetNextInstruction(insn)) {
					LLVMTypeRef ty = LLVMTypeOf(insn);
					if (LLVMGetTypeKind(ty) == LLVMVoidTypeKind) continue;

					uint32_t id = ssavar(insn);
					if (id >= L3_MAX_LOCALS) continue;

					if (id) {
						fprintf(out, ", ");
					} else {
						indent();
						fprintf(out, "local ");
					}

					if (LLVMGetTypeKind(ty) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(ty) == 64)
						fprintf(out, "v%ulo: number, v%uhi: number", id, id);
					else
						fprintf(out, "v%u: %s", id, liftType(ty).c());
				}
			}
			if (ssaBump) fputc('\n', out);
			if (ssaBump > L3_MAX_LOCALS) {
				indent();
				fputs("local __v = {}\n", out);
			}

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

			emitCfg(blocks[0]);
		} depth--;

		// uint32_t fid = functabBump++;
		// funcIds[fname(func)] = fid;
		uint32_t fid = *funcIds.find(fname(func));
		fprintf(out, "end\n_functab[%u] = %s\nmwrite(\"u32\", _mfunctab + %lu, %u)\n\n", fid, name.c(), mfunctabBump, fid);
		mfunctabBump += 4;

		func = LLVMGetNextFunction(func);
	}

	for (LLVMValueRef g = LLVMGetFirstGlobal(M); g; g = LLVMGetNextGlobal(g)) {
		LLVMValueRef init = LLVMGetInitializer(g);
		if (!init) continue;

		struct Entry { LLVMValueRef value; uint64_t off; };
		std::vector<Entry> stack = {{init, 0}};
		l3::string base = lname(LLVMGetValueName(g));
		while (!stack.empty()) {
			Entry e = stack.back();
			stack.pop_back();

			uint64_t off = e.off;
			LLVMValueRef c = e.value;

			if (LLVMIsNull(c) || LLVMIsUndef(c)) continue;

			LLVMTypeRef ty = LLVMTypeOf(c);
			LLVMTypeKind kind = LLVMGetTypeKind(ty);

			if (kind == LLVMStructTypeKind || kind == LLVMArrayTypeKind || kind == LLVMVectorTypeKind) {
				bool st = kind == LLVMStructTypeKind;
				uint32_t count = st ? LLVMCountStructElementTypes(ty) : kind == LLVMArrayTypeKind ? LLVMGetArrayLength(ty) : LLVMGetVectorSize(ty);
				for (uint32_t i = count; i-- > 0;) {
					LLVMTypeRef elemTy = LLVMGetElementType(ty);
					uint64_t elemOff = st ? LLVMOffsetOfElement(dl, ty, i) : i * LLVMABISizeOfType(dl, elemTy);
					stack.push_back({ LLVMGetAggregateElement(c, i), off + elemOff });
				}
				continue;
			}

			l3::string addr = base + " + " + l3::string(std::to_string(off).c_str());
			if (kind == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(ty) == 64) {
				LLVMTypeRef i32 = LLVMInt32TypeInContext(LLVMGetTypeContext(ty));
				uint64_t x = LLVMConstIntGetZExtValue(c);

				vmwrite(i32, false, addr, l3::string(std::to_string(x & 0xffffffffull).c_str()));
				fputc('\n', out);

				vmwrite(i32, false, addr + " + 4", l3::string(std::to_string(x >> 32).c_str()));
			} else {
				vmwrite(ty, false, addr, kind == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(ty) == 1 ? l3::string("1") : liftValue(c));
			}

			fputc('\n', out);
		}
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

	case LLVMArrayTypeKind:
	case LLVMVectorTypeKind:
	case LLVMStructTypeKind: {
		LLVMTypeKind kind = LLVMGetTypeKind(ty);
		bool st = kind == LLVMStructTypeKind;
		uint32_t count = st ? LLVMCountStructElementTypes(ty) : kind == LLVMArrayTypeKind ? LLVMGetArrayLength(ty) : LLVMGetVectorSize(ty);
		uint32_t id = tmpBump++;
		l3::string t = l3::string("t") + l3::string(std::to_string(id).c_str());
		l3::string p = l3::string("p") + l3::string(std::to_string(id).c_str());

		fprintf(out, "do local %s, %s = %s, %s", t.c(), p.c(), val.c(), addr.c());
		for (uint32_t i = 0, k = 1; i < count; i++) {
			LLVMTypeRef elty = st ? LLVMStructGetTypeAtIndex(ty, i) : LLVMGetElementType(ty);
			uint64_t off = st ? LLVMOffsetOfElement(dl, ty, i) : i * LLVMABISizeOfType(dl, elty);
			l3::string at = p + " + " + l3::string(std::to_string(off).c_str());
			bool wide = LLVMGetTypeKind(elty) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(elty) == 64;

			for (uint32_t h = 0; h < (wide ? 2u : 1u); h++) {
				fputc(' ', out);
				vmwrite(wide ? LLVMInt32TypeInContext(LLVMGetTypeContext(elty)) : elty, sign, h ? at + " + 4" : at, t + "[" + l3::string(std::to_string(k++).c_str()) + "]");
			}
		}
		fputs(" end", out);
		return;
	}

	default: s = l3::string("--[[cant write ") + llstrtype(ty) + "]]"; break;
	}

	fputs(s, out);
}

// Reacted 🎻 to your message
l3::string Lifter::fname(LLVMValueRef f) {
	return l3::string(LLVMGetValueName(f));// + "\x01" + std::to_string((uintptr_t)f);
}
