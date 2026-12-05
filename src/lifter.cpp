#include "lifter.h"

#include <llvm-c/Core.h>
#include <llvm-c/Types.h>
#include <llvm-c/Target.h>

#include "llutil.h"

void Lifter::liftModule(LLVMModuleRef M) {
	fputs("--!native\n--!optimize 2\n\ntype ptr = number\n\n", out);

	LLVMValueRef g = LLVMGetFirstGlobal(M);
	while (g) {
		LLVMTypeRef ty = LLVMGlobalGetValueType(g);
		uint64_t size = LLVMABISizeOfType(LLVMGetModuleDataLayout(M), ty);
		uint32_t alignment = LLVMABIAlignmentOfType(LLVMGetModuleDataLayout(M), ty);

		mglobalsBump = (mglobalsBump + alignment - 1) & ~(alignment - 1);

		fprintf(out, "-- %s\n", llstrvalue(g).get());
		fprintf(out, "local %s = _mglobals + %lu\n", LLVMGetValueName(g), mglobalsBump);

		if (LLVMValueRef init = LLVMGetInitializer(g)) {
			vmwrite(ty, false, LLVMGetValueName(g), liftValue(init));
			fputc('\n', out);
		}

		mglobalsBump += size;
		g = LLVMGetNextGlobal(g);
	}
	fputs("\n", out);

	LLVMValueRef func = LLVMGetFirstFunction(M);
	while (func) {
		LLVMTypeRef functy = LLVMGlobalGetValueType(func);
		const char* name = LLVMGetValueName(func);

		fprintf(out, "-- %s\n", llstrtype(functy).get());
		fprintf(out, "function %s(", name);

		uint32_t count = LLVMCountParams(func);
		for (uint32_t i = 0; i < count; i++) {
			LLVMValueRef param = LLVMGetParam(func, i);

			size_t _;
			const char* pname = LLVMGetValueName2(param, &_);
			if (i) fputs(", ", out);
			fprintf(out, "%s: %s", pname, liftType(LLVMTypeOf(param)).c());
		}
		fprintf(out, "): %s\n", liftType(LLVMGetReturnType(functy)).c());

		LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func);
		while (bb) {
			ssaBump = 0;

			LLVMValueRef insn = LLVMGetFirstInstruction(bb);
			while (insn) {
				fputc('\t', out);
				liftInsn(bb, insn);
				fputc('\n', out);
				insn = LLVMGetNextInstruction(insn);
			}
			bb = LLVMGetNextBasicBlock(bb);
		}

		fprintf(out, "end\n_mfunctab[%lu] = %s\n\n", mfunctabBump++, name);
		func = LLVMGetNextFunction(func);
	}
}

#define resultingInsn(fmt, ...) fprintf(out, "local v%u: %s = " fmt, nextssa(insn), liftType(LLVMTypeOf(insn)).c(), __VA_ARGS__)
void Lifter::liftInsn(LLVMBasicBlockRef, LLVMValueRef insn) {
	LLVMOpcode op = LLVMGetInstructionOpcode(insn);

	switch (op) {
	case LLVMRet: {
		if (LLVMGetNumOperands(insn))
			fprintf(out, "return %s", liftValue(LLVMGetOperand(insn, 0)).c());
		else
			fputs("return", out);
	} break;

	case LLVMLoad: {
		resultingInsn("%s", vmread(LLVMTypeOf(insn), false, liftValue(LLVMGetOperand(insn, 0))).c());
	} break;

	case LLVMStore: {
		LLVMValueRef op1 = LLVMGetOperand(insn, 0);
		vmwrite(LLVMTypeOf(op1), false, liftValue(LLVMGetOperand(insn, 1)), liftValue(op1));
	} break;

	case LLVMCall: {
		l3::string args;
		for (int i = 1; i < LLVMGetNumOperands(insn); i++) {
			if (i) args += ", ";
			args += liftValue(LLVMGetOperand(insn, i));
		}

		resultingInsn("%s(%s)", LLVMGetValueName(LLVMGetOperand(insn, 0)), args.c());
	} break;

	default: {
		fprintf(out, "-- %s", llstrvalue(insn).get());
	} break;
	}
}
#undef resultingInsn

l3::string Lifter::vmread(LLVMTypeRef ty, bool sign, const l3::string& addr) {
	switch (LLVMGetTypeKind(ty)) {
	case LLVMIntegerTypeKind: {
		uint32_t bits = LLVMGetIntTypeWidth(ty);
		const l3::string& prefix = sign ? 'i' : 'u';

		switch (bits) {
		case 1: case 8: return "_mread(\"" + prefix + "8\", " + addr + ")"; break;
		case 16: return "_mread(\"" + prefix + "16\", " + addr + ")"; break;
		case 32: return "_mread(\"" + prefix + "32\", " + addr + ")"; break;
		case 64: return "_mread(\"" + prefix + "64\", " + addr + ")"; break;
		default: break;
		}
	} break;

	case LLVMHalfTypeKind:
	case LLVMFloatTypeKind: return "_mread(\"f32\", " + addr + ")"; break;
	case LLVMDoubleTypeKind: return "_mread(\"f64\", " + addr + ")"; break;
	case LLVMPointerTypeKind: return "_mread(\"u32\", " + addr + ", 2)"; break;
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
		case 8: s = "_mwrite(\"" + prefix + "8\", " + addr + ", " + val + ")"; break;
		case 16: s = "_mwrite(\"" + prefix + "16\", " + addr + ", " + val + ")"; break;
		case 32: s = "_mwrite(\"" + prefix + "32\", " + addr + ", " + val + ")"; break;
		case 64: s = "_mwrite(\"" + prefix + "64\", " + addr + ", " + val + ")"; break;
		default: break;
		}
	} break;

	case LLVMHalfTypeKind:
	case LLVMFloatTypeKind: s = "_mwrite(\"f32\", " + addr + ", " + val + ")"; break;
	case LLVMDoubleTypeKind: s = "_mwrite(\"f64\", " + addr + ", " + val + ")"; break;
	case LLVMPointerTypeKind: s = "_mwrite(\"u32\", " + addr + ", " + val + ")"; break;
	default: break;
	}

	fputs(s, out);
}
