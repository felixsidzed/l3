#include "lifter.h"

#include <charconv>

#include <llvm-c/Core.h>

l3::string Lifter::liftType(LLVMTypeRef val) {
	if (!val)
		return "any";

	switch (LLVMGetTypeKind(val)) {
	case LLVMVoidTypeKind:
		return "unknown";

	case LLVMIntegerTypeKind:
		// TODO: properly handle width greater than 32
		return LLVMGetIntTypeWidth(val) == 1 ? "boolean" : "number";

	case LLVMHalfTypeKind:
	case LLVMFloatTypeKind:
	case LLVMDoubleTypeKind:
	case LLVMFP128TypeKind:
	case LLVMX86_FP80TypeKind:
	case LLVMPPC_FP128TypeKind:
		return "number";

	case LLVMPointerTypeKind:
		return "ptr";

	case LLVMArrayTypeKind:
	case LLVMVectorTypeKind:
	case LLVMScalableVectorTypeKind:
		return "{" + liftType(LLVMGetElementType(val)) + "}";

	case LLVMStructTypeKind:
		// TODO: proper typing w export type
		return "{[string]: any}";

	case LLVMFunctionTypeKind: {
		l3::string result = "(";

		uint32_t count = LLVMCountParamTypes(val);
		l3::vector<LLVMTypeRef> params(count);
		if (count)
			LLVMGetParamTypes(val, params.data);

		for (uint32_t i = 0; i < count; i++) {
			if (i) result += ", ";
			result += liftType(params[i]);
		}

		if (LLVMIsFunctionVarArg(val)) {
			if (count)
				result += ", ";

			result += "...any";
		}

		result += ") -> ";
		result += liftType(LLVMGetReturnType(val));

		return result;
	}

	case LLVMLabelTypeKind:
	case LLVMMetadataTypeKind:
	case LLVMTokenTypeKind:
		return "any";

	default:
		return "any";
	}
}

l3::string Lifter::liftValue(LLVMValueRef val) {
	if (!val)
		return "nil";

	switch (LLVMGetValueKind(val)) {
	case LLVMConstantIntValueKind: {
		uint32_t bits = LLVMGetIntTypeWidth(LLVMTypeOf(val));
		if (bits == 1)
			return LLVMConstIntGetZExtValue(val) ? "true" : "false";
		if (bits == 64) {
			uint64_t v = LLVMConstIntGetZExtValue(val);
			return std::to_string(v & 0xFFFFFFFFull) + ", " + std::to_string(v >> 32);
		}
		if (bits > 64)
			return std::to_string(LLVMConstIntGetSExtValue(val));
		return std::to_string(LLVMConstIntGetZExtValue(val));
	}

	case LLVMConstantFPValueKind: {
		LLVMBool losesInfo = false;
		double number = LLVMConstRealGetDouble(val, &losesInfo);

		char buf[64];
		auto [p, ec] = std::to_chars(buf, buf + sizeof(buf), number);
		if (ec != std::error_code()) return "";

		std::string s(buf, p);
		if (s == "inf")
			return "math.huge";
		if (s.find_first_of(".eE") == std::string::npos)
			s += ".0";
		return s;
	}

	case LLVMConstantPointerNullValueKind:
		return "0";

	case LLVMUndefValueValueKind:
	case LLVMPoisonValueValueKind: {
		LLVMTypeRef ty = LLVMTypeOf(val);
		if (LLVMGetTypeKind(ty) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(ty) == 64)
			return "nil, nil"; // ?????????????????????????????????????????????????????
		return "nil";
	}

	case LLVMArgumentValueKind: {
		LLVMTypeRef ty = LLVMTypeOf(val);
		bool wide = LLVMGetTypeKind(ty) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(ty) == 64;
		
		const l3::string& name = lname(LLVMGetValueName(val));
		if (name && !name.empty()) {
			if (wide) return "lo" + name + ", hi" + name;
			return name;
		}

		LLVMValueRef fn = LLVMGetParamParent(val);
		uint32_t count = LLVMCountParams(fn);
		for (unsigned i = 0; i < count; i++) {
			if (LLVMGetParam(fn, i) == val) {
				if (wide) return "loa" + std::to_string(i) + ", hia" + std::to_string(i);
				return "a" + std::to_string(i);
			}
		}
		return "nil";
	}

	case LLVMFunctionValueKind: {
		if (auto it = funcIds.find(fname(val)))
			return std::to_string(*it);
		else
		return "nil";
	}

	case LLVMGlobalVariableValueKind:
	case LLVMGlobalAliasValueKind:
	case LLVMGlobalIFuncValueKind: {
		const l3::string& name = lname(LLVMGetValueName(val));
		if (name)
			return name;
		return "nil";
	}

	case LLVMConstantExprValueKind: {
		LLVMOpcode opcode = LLVMGetConstOpcode(val);

		uint32_t count = LLVMGetNumOperands(val);
		if (count >= 2) {
			l3::string op;
			const l3::string& lhs = liftValue(LLVMGetOperand(val, 0));
			const l3::string& rhs = liftValue(LLVMGetOperand(val, 1));

			switch (opcode) {
			case LLVMAdd: case LLVMFAdd: op = "+"; break;
			case LLVMSub: case LLVMFSub: op = "-"; break;
			case LLVMMul: case LLVMFMul: op = "*"; break;
			case LLVMSDiv: case LLVMUDiv: case LLVMFDiv: op = "/"; break;
			case LLVMSRem: case LLVMURem: case LLVMFRem: op = "%"; break;
			case LLVMShl: return "bit32.lshift(" + lhs + ", " + rhs + ")";
			case LLVMLShr: return "bit32.rshift(" + lhs + ", " + rhs + ")";
			case LLVMAShr: return "bit32.arshift(" + lhs + ", " + rhs + ")";
			case LLVMAnd: return "bit32.band(" + lhs + ", " + rhs + ")";
			case LLVMOr: return "bit32.bor(" + lhs + ", " + rhs + ")";
			case LLVMXor: return "bit32.bxor(" + lhs + ", " + rhs + ")";
			default: break;
			}

			if (!op.empty())
				return "(" + lhs + op + rhs + ")";
		} else if (count >= 1) {
			const l3::string& value = liftValue(LLVMGetOperand(val, 0));

			switch (opcode) {
			case LLVMFNeg:
				return "(-" + value + ")";
			case LLVMTrunc:
			case LLVMZExt:
			case LLVMSExt:
			case LLVMFPToUI:
			case LLVMFPToSI:
			case LLVMUIToFP:
			case LLVMSIToFP:
			case LLVMFPTrunc:
			case LLVMFPExt:
			case LLVMPtrToInt:
			case LLVMIntToPtr:
			case LLVMBitCast:
			case LLVMAddrSpaceCast:
				return value;
			default:
				break;
			}
		} else if (opcode == LLVMSelect && count >= 3)
			return "(" + liftValue(LLVMGetOperand(val, 0)) + " and " + liftValue(LLVMGetOperand(val, 1)) + " or " + liftValue(LLVMGetOperand(val, 2)) + ")";
		else if (opcode == LLVMICmp && count >= 2) {
			l3::string op;

			switch (LLVMGetICmpPredicate(val)) {
			case LLVMIntEQ: op = "=="; break;
			case LLVMIntNE: op = "~="; break;
			case LLVMIntSLT: case LLVMIntULT: op = "<"; break;
			case LLVMIntSGT: case LLVMIntUGT: op = ">"; break;
			case LLVMIntSLE: case LLVMIntULE: op = "<="; break;
			case LLVMIntSGE: case LLVMIntUGE: op = ">="; break;
			default: return "nil";
			}

			return "(" + liftValue(LLVMGetOperand(val, 0)) + op + liftValue(LLVMGetOperand(val, 1)) + ")";
		} else if (opcode == LLVMFCmp && count >= 2) {
			l3::string op;

			switch (LLVMGetFCmpPredicate(val)) {
			case LLVMRealOEQ: case LLVMRealUEQ: op = "=="; break;
			case LLVMRealONE: case LLVMRealUNE: op = "~="; break;
			case LLVMRealOLT: case LLVMRealULT: op = "<"; break;
			case LLVMRealOGT: case LLVMRealUGT: op = ">"; break;
			case LLVMRealOLE: case LLVMRealULE: op = "<="; break;
			case LLVMRealOGE: case LLVMRealUGE: op = ">="; break;
			default: return "nil";
			}

			return "(" + liftValue(LLVMGetOperand(val, 0)) + op + liftValue(LLVMGetOperand(val, 1)) + ")";
		}
	}

	case LLVMConstantArrayValueKind:
	case LLVMConstantVectorValueKind: {
		l3::string result = "{";
		uint32_t count = LLVMGetNumOperands(val);

		for (uint32_t i = 0; i < count; i++) {
			if (i) result += ", ";
			result += liftValue(LLVMGetOperand(val, i));
		}

		return result + "}";
	}

	case LLVMConstantDataArrayValueKind:
	case LLVMConstantDataVectorValueKind: {
		l3::string result = "{";
		uint32_t count = LLVMGetArrayLength(LLVMTypeOf(val));

		for (uint32_t i = 0; i < count; i++) {
			if (i) result += ", ";

			LLVMValueRef element = LLVMGetAggregateElement(val, i);
			result += liftValue(element);
		}

		return result + "}";
	}

	case LLVMConstantStructValueKind: {
		l3::string result = "{";
		uint32_t count = LLVMGetNumOperands(val);
		for (uint32_t i = 0; i < count; i++) {
			if (i) result += ", ";
			result += liftValue(LLVMGetOperand(val, i));
		}
		return result + "}";
	}

	case LLVMInstructionValueKind: {
		if (auto it = insnResult.find(val)) {
			LLVMTypeRef ty = LLVMTypeOf(val);
			if (LLVMGetTypeKind(ty) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(ty) == 64)
				return vname(*it, 0) + ", " + vname(*it, 1);
			return vname(*it);
		}
		return "nil";
	} break;

	case LLVMConstantAggregateZeroValueKind: {
		LLVMTypeRef ty = LLVMTypeOf(val);

		switch (LLVMGetTypeKind(ty)) {
		case LLVMIntegerTypeKind:
			if (LLVMGetIntTypeWidth(ty) == 64)
				return "0, 0";
			return "0";

		case LLVMFloatTypeKind:
		case LLVMDoubleTypeKind:
			return "0.0";

		case LLVMPointerTypeKind:
			return "nil";

		case LLVMArrayTypeKind:
		case LLVMVectorTypeKind:
		case LLVMStructTypeKind: {
			uint32_t count = 0;
			bool isStruct = LLVMGetTypeKind(ty) == LLVMStructTypeKind;

			if (isStruct)
				count = LLVMCountStructElementTypes(ty);
			else if (LLVMGetTypeKind(ty) == LLVMArrayTypeKind)
				count = LLVMGetArrayLength(ty);
			else
				count = LLVMGetVectorSize(ty);

			l3::string result = "{";

			for (uint32_t i = 0; i < count; i++) {
				if (i) result += ", ";

				LLVMTypeRef elty = isStruct ? LLVMStructGetTypeAtIndex(ty, i) : LLVMGetElementType(ty);
				switch (LLVMGetTypeKind(elty)) {
				case LLVMIntegerTypeKind:
					result += LLVMGetIntTypeWidth(elty) == 64 ? "0, 0" : "0";
					break;
				case LLVMPointerTypeKind:
					result += "nil";
					break;
				case LLVMFloatTypeKind:
				case LLVMDoubleTypeKind:
					result += "0.0";
					break;
				default:
					result += "nil";
					break;
				}
			}

			return result + "}";
		}

		default:
			return "nil";
		}
	}

	default:
		return "nil";
	}
}

l3::string Lifter::lname(l3::string name) {
	std::replace_if(name.data(), name.data() + name.length(),
		[](unsigned char c) {
			return !((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_');
		}, '_'
	);
	return name;
}

l3::string Lifter::vname(uint32_t id, int half) {
	char buf[32];
	if (id >= L3_MAX_LOCALS) snprintf(buf, sizeof(buf), "__v[%u]", id * 2 + (half == 1));
	else snprintf(buf, sizeof(buf), "v%u%s", id, half < 0 ? "" : half ? "hi" : "lo");
	return buf;
}
