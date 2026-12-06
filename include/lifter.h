#pragma once

#include <cstdio>

#include <llvm-c/Core.h>
#include <llvm-c/Target.h>
#include <llvm-c/Types.h>

#include "core/map.h"
#include "core/set.h"
#include "core/string.h"
#include "core/vector.h"

class Lifter { // technically raiser/lifter (instead of transpiler/translator) since luau is higher than llvm ir
public:
	FILE* out; // this has to be a dogwhistle
	LLVMTargetDataRef dl;

	l3::map<LLVMValueRef, uint32_t> insnResult;
	
	uint32_t ssaBump = 0;
	uint32_t functabBump = 1;
	uint64_t mglobalsBump = 0;
	uint64_t mfunctabBump = 0;

	uint32_t depth = 0;

	void liftModule(LLVMModuleRef M);
	void liftInsn(LLVMBasicBlockRef bb, LLVMValueRef insn);

	l3::string lname(l3::string name);
	l3::string liftType(LLVMTypeRef ty);
	l3::string liftValue(LLVMValueRef val);

	l3::string vmread(LLVMTypeRef ty, bool sign, const l3::string& addr);
	void vmwrite(LLVMTypeRef ty, bool sign, const l3::string& addr, const l3::string& val);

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
};
