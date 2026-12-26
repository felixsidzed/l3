#pragma once

#include <cstdio>

#include <llvm-c/Core.h>
#include <llvm-c/Target.h>
#include <llvm-c/Types.h>

#include "core/map.h"
#include "core/set.h"
#include "core/string.h"
#include "core/vector.h"
#include "llutil.h"

class Lifter { // technically raiser/lifter (instead of transpiler/translator) since luau is higher than llvm ir
public:
	struct Loop {
		bool repeat;
		LLVMBasicBlockRef header, latch, exit;
	};

	FILE* out; // this has to be a dogwhistle
	LLVMTargetDataRef dl;

	l3::map<LLVMValueRef, uint32_t> funcIds;
	l3::map<LLVMValueRef, uint32_t> insnResult;
	
	uint32_t ssaBump = 0;
	uint32_t tmpBump = 0;
	uint32_t functabBump = 1;
	uint64_t mglobalsBump = 0;
	uint64_t mfunctabBump = 0;

	uint32_t depth = 0;
	bool duplicateBlock = false;

	l3::vector<Loop> loops;
	l3::vector<bool> emitted;
	l3::vector<LLVMBasicBlockRef> blocks;
	l3::map<LLVMBasicBlockRef, uint32_t> bbIndex;

	void liftModule(LLVMModuleRef M);
	void liftInsn(LLVMBasicBlockRef bb, LLVMValueRef insn);

	l3::string lname(l3::string name);
	l3::string liftType(LLVMTypeRef ty);
	l3::string liftValue(LLVMValueRef val);

	l3::string vmread(LLVMTypeRef ty, bool sign, const l3::string& addr);
	void vmwrite(LLVMTypeRef ty, bool sign, const l3::string& addr, const l3::string& val);

	void liftCfg(LLVMValueRef func);
	void emitBody(LLVMBasicBlockRef bb);
	void emitCfg(LLVMBasicBlockRef entry);
	LLVMBasicBlockRef emitLoop(LLVMBasicBlockRef header);
	LLVMBasicBlockRef emitIf(LLVMBasicBlockRef bb, bool tail);
	void emitEdge(LLVMBasicBlockRef from, LLVMBasicBlockRef to);
	void emitRegion(LLVMBasicBlockRef bb, LLVMBasicBlockRef stop, bool tail, bool entry = false);

	bool isHeader(LLVMBasicBlockRef bb);
	bool hasPhi(LLVMBasicBlockRef bb) {
		LLVMValueRef first = LLVMGetFirstInstruction(bb);
		return first && LLVMGetInstructionOpcode(first) == LLVMPHI;
	}
	l3::vector<bool> reach(LLVMBasicBlockRef from, uint32_t lo, uint32_t hi);
	bool is64(LLVMTypeRef ty) { return LLVMGetTypeKind(ty) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(ty) == 64; }
	LLVMBasicBlockRef succ(LLVMBasicBlockRef bb, uint32_t i) { return LLVMGetSuccessor(LLVMGetBasicBlockTerminator(bb), i); }
	uint32_t nsucc(LLVMBasicBlockRef bb) { return LLVMGetNumSuccessors(LLVMGetBasicBlockTerminator(bb)); }

	void indent() {
		for (uint32_t i = 0; i < depth; i++)
			fputc('\t', out);
	}

	uint32_t ssavar(LLVMValueRef insn) {
		if (auto it = insnResult.find(insn))
			return *it;

		uint32_t i = ssaBump++;
		insnResult[insn] = i;
		return i;
	}

	l3::string vname(uint32_t id, int half = -1);
};
