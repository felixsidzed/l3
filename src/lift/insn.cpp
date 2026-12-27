#include "lifter.h"

#include <cstdlib>
#include <cstring>

#include <llvm-c/Core.h>
#include <llvm-c/Target.h>

#include "llutil.h"

static uint32_t intbits(LLVMTypeRef ty) {
	switch (LLVMGetTypeKind(ty)) {
	case LLVMIntegerTypeKind:
		return LLVMGetIntTypeWidth(ty);
	case LLVMPointerTypeKind:
		return 32;
	default:
		return 0;
	}
}

static inline bool isi64(LLVMTypeRef ty) {
	return LLVMGetTypeKind(ty) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(ty) == 64;
}

static inline l3::string num(uint64_t v) {
	char buf[24];
	snprintf(buf, sizeof(buf), "%llu", (unsigned long long)v);
	return buf;
}

static inline l3::string snum(int64_t v) {
	char buf[24];
	snprintf(buf, sizeof(buf), "%lld", (long long)v);
	return buf;
}

static inline l3::string mask(uint32_t bits) {
	return num(bits >= 32 ? 0xFFFFFFFFull : (1ull << bits) - 1);
}

static inline l3::string wrap(uint32_t bits, const l3::string& e) {
	if (bits == 64)
		return e;
	return "bit32.band(" + e + ", " + mask(bits) + ")";
}

static inline l3::string sext(uint32_t bits, const l3::string& e) {
	if (bits >= 32)
		return e;
	return "bit32.arshift(bit32.lshift(" + e + ", " + num(32 - bits) + "), " + num(32 - bits) + ")";
}

static inline l3::string sint(uint32_t bits, const l3::string& e) {
	if (bits >= 64)
		return e;
	const uint64_t sign = 1ull << (bits - 1);
	const l3::string& in = bits < 32 ? "bit32.band(" + e + ", " + mask(bits) + ")" : e;
	return "(bit32.bxor(" + in + ", " + num(sign) + ") - " + num(sign) + ")";
}

static inline l3::string mul32(const l3::string& a, const l3::string& b) {
	return "((" + a + " * bit32.rshift(" + b + ", 16)) % 65536 * 65536 + " + a + " * bit32.band(" + b + ", 65535))";
}

static void halves(const l3::string& e, l3::string& lo, l3::string& hi) {
	const char* s = e.c();
	size_t n = strlen(s);
	int depth = 0;

	for (size_t i = 0; i < n; i++) {
		char c = s[i];
		if (c == '(' || c == '{' || c == '[')
			depth++;
		else if (c == ')' || c == '}' || c == ']')
			depth--;
		else if (c == ',' && !depth) {
			size_t j = i + 1;
			if (s[j] == ' ')
				j++;

			lo = l3::string(s, i);
			hi = l3::string(s + j);
			return;
		}
	}

	lo = e;
	hi = "0";
}

static l3::string intbin(LLVMOpcode op, uint32_t bits, const l3::string& a, const l3::string& b) {
	if (bits == 1) {
		switch (op) {
		case LLVMAnd: case LLVMMul: return "(" + a + " and " + b + ")";
		case LLVMOr: return "(" + a + " or " + b + ")";
		case LLVMXor: case LLVMAdd: case LLVMSub: return "(" + a + " ~= " + b + ")";
		default: return "";
		}
	}

	if (bits > 32)
		return "";

	switch (op) {
	case LLVMAdd: return wrap(bits, "(" + a + " + " + b + ")");
	case LLVMSub: return wrap(bits, "(" + a + " - " + b + ")");
	case LLVMMul: return wrap(bits, mul32(a, b));
	case LLVMUDiv: return "(" + a + " // " + b + ")";
	case LLVMSDiv: return "bit32.band(math.modf(" + sint(bits, a) + " / " + sint(bits, b) + "), " + mask(bits) + ")";
	case LLVMURem: return "(" + a + " % " + b + ")";
	case LLVMSRem: return wrap(bits, "math.fmod(" + sint(bits, a) + ", " + sint(bits, b) + ")");
	case LLVMShl: return wrap(bits, "bit32.lshift(" + a + ", " + b + ")");
	case LLVMLShr: return "bit32.rshift(" + a + ", " + b + ")";
	case LLVMAShr: return wrap(bits, "bit32.arshift(" + sext(bits, a) + ", " + b + ")");
	case LLVMAnd: return "bit32.band(" + a + ", " + b + ")";
	case LLVMOr: return "bit32.bor(" + a + ", " + b + ")";
	case LLVMXor: return "bit32.bxor(" + a + ", " + b + ")";
	default: return "";
	}
}

static l3::string intbin64(LLVMOpcode op, const l3::string& a, const l3::string& b) {
	l3::string al, ah, bl, bh;
	halves(a, al, ah);
	halves(b, bl, bh);

	switch (op) {
	case LLVMAdd:
		return "bit32.band("+al+" + "+bl+", 0xFFFFFFFF), bit32.band("+ah+" + "+bh+" + ("+al+" + "+bl+" >= 0x100000000 and 1 or 0), 0xFFFFFFFF)";
	case LLVMSub:
		return "bit32.band("+al+ " - "+bl+", 0xFFFFFFFF), bit32.band("+ah+ " - "+bh+ " - ("+al+ " < "+bl+ " and 1 or 0), 0xFFFFFFFF)";
	case LLVMAnd:
		return "bit32.band("+al+ ", "+bl+ "), bit32.band("+ah+ ", "+bh+ ")";
	case LLVMOr:
		return "bit32.bor("+al+ ", "+bl+ "), bit32.bor("+ah+ ", "+bh+ ")";
	case LLVMXor:
		return "bit32.bxor("+al+ ", "+bl+ "), bit32.bxor("+ah+ ", "+bh+ ")";

	case LLVMMul: return "_i64_mul("+al+ ", "+ah+ ", "+bl+ ", "+bh+ ")";
	case LLVMUDiv: return "_i64_udiv("+al+ ", "+ah+ ", "+bl+ ", "+bh+ ")";
	case LLVMSDiv: return "_i64_sdiv("+al+ ", "+ah+ ", "+bl+ ", "+bh+ ")";
	case LLVMURem: return "_i64_urem("+al+ ", "+ah+ ", "+bl+ ", "+bh+ ")";
	case LLVMSRem: return "_i64_srem("+al+ ", "+ah+ ", "+bl+ ", "+bh+ ")";
	case LLVMShl: return "_i64_shl("+al+ ", "+ah+ ", "+bl+ ")";
	case LLVMLShr: return "_i64_lshr("+al+ ", "+ah+ ", "+bl+ ")";
	case LLVMAShr: return "_i64_ashr("+al+ ", "+ah+ ", "+bl+ ")";
	default: return "";
	}
}

static l3::string icmp(LLVMIntPredicate pred, uint32_t bits, const l3::string& a, const l3::string& b) {
	const char* rel = nullptr;
	bool sign = false;

	switch (pred) {
	case LLVMIntEQ: rel = "=="; break;
	case LLVMIntNE: rel = "~="; break;
	case LLVMIntUGT: rel = ">"; break;
	case LLVMIntUGE: rel = ">="; break;
	case LLVMIntULT: rel = "<"; break;
	case LLVMIntULE: rel = "<="; break;
	case LLVMIntSGT: rel = ">"; sign = true; break;
	case LLVMIntSGE: rel = ">="; sign = true; break;
	case LLVMIntSLT: rel = "<"; sign = true; break;
	case LLVMIntSLE: rel = "<="; sign = true; break;
	default: return "";
	}

	if (bits == 1) {
		if (sign || (pred != LLVMIntEQ && pred != LLVMIntNE))
			return "";
		return "(" + a + " " + rel + " " + b + ")";
	}

	if (sign)
		return "(" + sint(bits, a) + " " + rel + " " + sint(bits, b) + ")";

	return "(" + a + " " + rel + " " + b + ")";
}

static l3::string icmp64(LLVMIntPredicate pred, const l3::string& a, const l3::string& b) {
	l3::string al, ah, bl, bh;
	halves(a, al, ah);
	halves(b, bl, bh);

	if (pred == LLVMIntEQ)
		return "("+al+ " == "+bl+ " and "+ah+ " == "+bh+ ")";
	else if (pred == LLVMIntNE)
		return "("+al+ " ~= "+bl+ " or "+ah+ " ~= "+bh+ ")";

	bool sign = false;
	const char* rel = nullptr;
	const char* strict = nullptr;

	switch (pred) {
	case LLVMIntUGT: rel = ">"; strict = ">"; break;
	case LLVMIntUGE: rel = ">="; strict = ">"; break;
	case LLVMIntULT: rel = "<"; strict = "<"; break;
	case LLVMIntULE: rel = "<="; strict = "<"; break;
	case LLVMIntSGT: rel = ">"; strict = ">"; sign = true; break;
	case LLVMIntSGE: rel = ">="; strict = ">"; sign = true; break;
	case LLVMIntSLT: rel = "<"; strict = "<"; sign = true; break;
	case LLVMIntSLE: rel = "<="; strict = "<"; sign = true; break;
	default: return "";
	}

	if (sign) {
		ah = "bit32.bxor("+ah+ ", 0x80000000)";
		bh = "bit32.bxor("+bh+ ", 0x80000000)";
	}

	return "("+ah+ " " + strict + " "+bh+ " or ("+ah+ " == "+bh+ " and "+al+ " " + rel + " "+bl+ "))";
}

static l3::string fcmp(LLVMRealPredicate pred, const l3::string& a, const l3::string& b) {
	switch (pred) {
	case LLVMRealPredicateFalse: return "false";
	case LLVMRealPredicateTrue: return "true";
	case LLVMRealOEQ: return "(" + a + " == " + b + ")";
	case LLVMRealOGT: return "(" + a + " > " + b + ")";
	case LLVMRealOGE: return "(" + a + " >= " + b + ")";
	case LLVMRealOLT: return "(" + a + " < " + b + ")";
	case LLVMRealOLE: return "(" + a + " <= " + b + ")";
	case LLVMRealONE: return "(" + a + " < " + b + " or " + a + " > " + b + ")";
	case LLVMRealORD: return "(" + a + " == " + a + " and " + b + " == " + b + ")";
	case LLVMRealUNO: return "(" + a + " ~= " + a + " or " + b + " ~= " + b + ")";
	case LLVMRealUEQ: return "(" + a + " == " + b + " or " + a + " ~= " + a + " or " + b + " ~= " + b + ")";
	case LLVMRealUGT: return "(not (" + a + " <= " + b + "))";
	case LLVMRealUGE: return "(not (" + a + " < " + b + "))";
	case LLVMRealULT: return "(not (" + a + " >= " + b + "))";
	case LLVMRealULE: return "(not (" + a + " > " + b + "))";
	case LLVMRealUNE: return "(" + a + " ~= " + b + ")";
	default: return "";
	}
}

static l3::string cast(LLVMOpcode op, LLVMTypeRef from, LLVMTypeRef to, const l3::string& v) {
	uint32_t sb = intbits(from);
	uint32_t db = intbits(to);

	l3::string lo, hi;
	if (isi64(from))
		halves(v, lo, hi);

	if (op == LLVMBitCast) {
		LLVMTypeKind fk = LLVMGetTypeKind(from);
		LLVMTypeKind tk = LLVMGetTypeKind(to);

		if (fk == LLVMVectorTypeKind && intbits(LLVMGetElementType(from)) == 1 && db && db <= 32 && LLVMGetVectorSize(from) == db) {
			l3::string r = "(";
			for (uint32_t i = 0; i < db; i++) {
				if (i) r += " + ";
				r += "(" + v + "[" + num(i + 1) + "] and " + num(1ull << i) + " or 0)";
			}
			return r + ")";
		} else if (tk == LLVMVectorTypeKind && intbits(LLVMGetElementType(to)) == 1 && sb && sb <= 32 && LLVMGetVectorSize(to) == sb) {
			l3::string r = "{";
			for (uint32_t i = 0; i < sb; i++) {
				if (i) r += ", ";
				r += "bit32.band(" + v + ", " + num(1ull << i) + ") ~= 0";
			}
			return r + "}";
		} else if (fk == LLVMVectorTypeKind || tk == LLVMVectorTypeKind)
			return "";
		else if (fk == LLVMDoubleTypeKind && db == 64)
			return "string.unpack(\"<I4I4\", string.pack(\"<d\", " + v + "))";
		else if (sb == 64 && tk == LLVMDoubleTypeKind)
			return "string.unpack(\"<d\", string.pack(\"<I4I4\", " + lo + ", " + hi + "))";
		else if (fk == LLVMFloatTypeKind && db == 32)
			return "string.unpack(\"<I4\", string.pack(\"<f\", " + v + "))";
		else if (sb == 32 && tk == LLVMFloatTypeKind)
			return "string.unpack(\"<f\", string.pack(\"<I4\", " + v + "))";
	}

	switch (op) {
	case LLVMTrunc:
		if (!sb || !db)
			return "";
		if (sb == 64) {
			if (db == 1)
				return "(bit32.band(" + lo + ", 1) ~= 0)";
			return wrap(db, lo);
		}
		if (db == 1)
			return "(bit32.band(" + v + ", 1) ~= 0)";
		return wrap(db, v);

	case LLVMZExt:
		if (!sb)
			return "";
		if (db == 64) {
			if (sb == 1)
				return "(" + v + " and 1 or 0), 0";
			return v + ", 0";
		}
		if (sb == 1)
			return "(" + v + " and 1 or 0)";
		return v;

	case LLVMSExt: {
		if (!sb || !db)
			return "";
		if (db == 64) {
			if (sb == 1) {
				const l3::string& m = "(" + v + " and 0xFFFFFFFF or 0)";
				return m + ", " + m;
			}

			const l3::string& s = sext(sb, v);
			return s + ", bit32.arshift(" + s + ", 31)";
		}
		if (sb == 1)
			return "(" + v + " and " + mask(db) + " or 0)";
		return wrap(db, sext(sb, v));
	}

	case LLVMFPToUI:
	case LLVMFPToSI:
		if (!db || db == 1)
			return "";
		if (db == 64)
			return (op == LLVMFPToUI ? "_i64_fptoui(" : "_i64_fptosi(") + v + ")";
		return wrap(db, "bit32.band(" + v + ")");

	case LLVMSIToFP:
		if (!sb)
			return "";
		if (sb == 1)
			return "(" + v + " and -1 or 0)";
		if (sb == 64)
			return "((" + hi + " - (" + hi + " >= 0x80000000 and 0x100000000 or 0)) * 0x100000000 + " + lo + ")";
		return sint(sb, v);

	case LLVMUIToFP:
		if (!sb)
			return "";
		if (sb == 1)
			return "(" + v + " and 1 or 0)";
		if (sb == 64)
			return "(" + hi + " * 0x100000000 + " + lo + ")";
		return v;

	case LLVMPtrToInt:
		if (db == 64)
			return v + ", 0";
		return v;

	case LLVMIntToPtr:
		if (sb == 64)
			return lo;
		return v;

	case LLVMFPTrunc:
	case LLVMFPExt:
	case LLVMBitCast:
	case LLVMAddrSpaceCast:
	case LLVMFreeze:
		if ((sb == 64) != (db == 64))
			return "";
		return v;

	default:
		return "";
	}
}

#define operand(i) (liftValue(LLVMGetOperand(insn, i)))
#define resultingInsn(fmt, ...) fprintf(out, "%s = " fmt, vname(ssavar(insn)).c(), __VA_ARGS__)
#define resultingInsn64(fmt, ...) do { uint32_t id_ = ssavar(insn); fprintf(out, "%s, %s = " fmt, vname(id_, 0).c(), vname(id_, 1).c(), __VA_ARGS__); } while (false)
void Lifter::liftInsn(LLVMBasicBlockRef bb, LLVMValueRef insn) {
	LLVMOpcode op = LLVMGetInstructionOpcode(insn);
	LLVMTypeRef ty = LLVMTypeOf(insn);

	l3::string expr;

	if (LLVMGetTypeKind(ty) == LLVMVectorTypeKind) {
		bool binary = false, unary = false;

		switch (op) {
		case LLVMAdd: case LLVMSub: case LLVMMul:
		case LLVMUDiv: case LLVMSDiv: case LLVMURem: case LLVMSRem:
		case LLVMShl: case LLVMLShr: case LLVMAShr:
		case LLVMAnd: case LLVMOr: case LLVMXor:
		case LLVMFAdd: case LLVMFSub: case LLVMFMul: case LLVMFDiv: case LLVMFRem:
		case LLVMICmp: case LLVMFCmp:
			binary = true;
			break;
		case LLVMTrunc: case LLVMZExt: case LLVMSExt:
		case LLVMFPToUI: case LLVMFPToSI: case LLVMUIToFP: case LLVMSIToFP:
		case LLVMFPTrunc: case LLVMFPExt: case LLVMPtrToInt: case LLVMIntToPtr:
		case LLVMBitCast: case LLVMAddrSpaceCast: case LLVMFreeze: case LLVMFNeg: {
			LLVMTypeRef from = LLVMTypeOf(LLVMGetOperand(insn, 0));
			unary = LLVMGetTypeKind(from) == LLVMVectorTypeKind && LLVMGetVectorSize(from) == LLVMGetVectorSize(ty);
		} break;
		default:
			break;
		}

		if (binary || unary || op == LLVMSelect || op == LLVMShuffleVector) {
			uint32_t n = LLVMGetVectorSize(ty);
			LLVMTypeRef et = LLVMGetElementType(ty);

			LLVMValueRef a = LLVMGetOperand(insn, 0);
			LLVMTypeRef at = LLVMTypeOf(a);
			bool avec = LLVMGetTypeKind(at) == LLVMVectorTypeKind;
			LLVMTypeRef st = avec ? LLVMGetElementType(at) : at;

			bool ok = !isi64(et) && !isi64(st);
			l3::string table = "{";

			// bat simpson im sorry
			auto lane = [&](LLVMValueRef v, uint32_t i) -> l3::string {
				if (LLVMIsConstant(v))
					if (LLVMValueRef e = LLVMGetAggregateElement(v, i))
						return liftValue(e);
				return liftValue(v) + "[" + num(i + 1) + "]";
			};

			for (uint32_t i = 0; ok && i < n; i++) {
				l3::string e;

				if (op == LLVMShuffleVector) {
					int m = LLVMGetMaskValue(insn, i);
					uint32_t width = LLVMGetVectorSize(at);

					if (m == LLVMGetUndefMaskElem())
						e = "nil";
					else if ((uint32_t)m < width)
						e = lane(a, m);
					else
						e = lane(LLVMGetOperand(insn, 1), m - width);
				} else if (op == LLVMSelect) {
					const l3::string& c = avec ? lane(a, i) : liftValue(a);
					e = "(if " + c + " then " + lane(LLVMGetOperand(insn, 1), i) + " else " + lane(LLVMGetOperand(insn, 2), i) + ")";
				} else if (unary) {
					if (op == LLVMFNeg)
						e = "(-" + lane(a, i) + ")";
					else
						e = cast(op, st, et, lane(a, i));
				} else {
					const l3::string& x = lane(a, i);
					const l3::string& y = lane(LLVMGetOperand(insn, 1), i);

					switch (op) {
					case LLVMICmp: e = icmp(LLVMGetICmpPredicate(insn), intbits(st), x, y); break;
					case LLVMFCmp: e = fcmp(LLVMGetFCmpPredicate(insn), x, y); break;
					case LLVMFAdd: e = "(" + x + " + " + y + ")"; break;
					case LLVMFSub: e = "(" + x + " - " + y + ")"; break;
					case LLVMFMul: e = "(" + x + " * " + y + ")"; break;
					case LLVMFDiv: e = "(" + x + " / " + y + ")"; break;
					case LLVMFRem: e = "math.fmod(" + x + ", " + y + ")"; break;
					default: e = intbin(op, intbits(et), x, y); break;
					}
				}

				if (e.empty())
					ok = false;

				if (i) table += ", ";
				table += e;
			}

			if (ok) {
				table += "}";
				resultingInsn("%s", table.c());
			} else
				fprintf(out, "-- %s", llstrvalue(insn).c());
			return;
		}
	}

	switch (op) {
	case LLVMRet: {
		if (LLVMGetNumOperands(insn)) {
			fprintf(out, "return %s", operand(0).c());
		} else
			fputs("return", out);
	} return;

	case LLVMAdd: case LLVMSub: case LLVMMul:
	case LLVMUDiv: case LLVMSDiv: case LLVMURem: case LLVMSRem:
	case LLVMShl: case LLVMLShr: case LLVMAShr:
	case LLVMAnd: case LLVMOr: case LLVMXor: {
		uint32_t bits = intbits(ty);
		if (bits == 64)
			expr = intbin64(op, operand(0), operand(1));
		else if (bits)
			expr = intbin(op, bits, operand(0), operand(1));
	} break;

	case LLVMFAdd: expr = "(" + operand(0) + " + " + operand(1) + ")"; break;
	case LLVMFSub: expr = "(" + operand(0) + " - " + operand(1) + ")"; break;
	case LLVMFMul: expr = "(" + operand(0) + " * " + operand(1) + ")"; break;
	case LLVMFDiv: expr = "(" + operand(0) + " / " + operand(1) + ")"; break;
	case LLVMFRem: expr = "math.fmod(" + operand(0) + ", " + operand(1) + ")"; break;
	case LLVMFNeg: expr = "(-" + operand(0) + ")"; break;

	case LLVMICmp: {
		uint32_t bits = intbits(LLVMTypeOf(LLVMGetOperand(insn, 0)));
		if (bits == 64)
			expr = icmp64(LLVMGetICmpPredicate(insn), operand(0), operand(1));
		else if (bits)
			expr = icmp(LLVMGetICmpPredicate(insn), bits, operand(0), operand(1));
	} break;

	case LLVMFCmp: {
		expr = fcmp(LLVMGetFCmpPredicate(insn), operand(0), operand(1));
	} break;

	case LLVMTrunc: case LLVMZExt: case LLVMSExt:
	case LLVMFPToUI: case LLVMFPToSI: case LLVMUIToFP: case LLVMSIToFP:
	case LLVMFPTrunc: case LLVMFPExt:
	case LLVMPtrToInt: case LLVMIntToPtr: case LLVMBitCast: case LLVMAddrSpaceCast:
	case LLVMFreeze: {
		expr = cast(op, LLVMTypeOf(LLVMGetOperand(insn, 0)), ty, operand(0));
	} break;

	case LLVMSelect: {
		if (isi64(ty)) {
			l3::string tl, th, fl, fh;
			halves(operand(1), tl, th);
			halves(operand(2), fl, fh);

			const l3::string& c = operand(0);
			expr = "(if " + c + " then " + tl + " else " + fl + "), (if " + c + " then " + th + " else " + fh + ")";
		} else
			expr = "(if " + operand(0) + " then " + operand(1) + " else " + operand(2) + ")";
	} break;

	case LLVMGetElementPtr: {
		LLVMTypeRef cur = LLVMGetGEPSourceElementType(insn);
		l3::string dyn;
		int64_t off = 0;

		uint32_t count = LLVMGetNumOperands(insn);
		for (uint32_t i = 1; i < count; i++) {
			LLVMValueRef idx = LLVMGetOperand(insn, i);

			if (i > 1) {
				if (LLVMGetTypeKind(cur) == LLVMStructTypeKind) {
					unsigned field = LLVMConstIntGetZExtValue(idx);
					off += LLVMOffsetOfElement(dl, cur, field);
					cur = LLVMStructGetTypeAtIndex(cur, field);
					continue;
				}

				cur = LLVMGetElementType(cur);
			}

			int64_t size = LLVMABISizeOfType(dl, cur);
			if (LLVMIsAConstantInt(idx)) {
				off += LLVMConstIntGetSExtValue(idx) * size;
				continue;
			}

			l3::string iv = liftValue(idx);
			uint32_t ib = intbits(LLVMTypeOf(idx));
			if (ib == 64) {
				l3::string ilo, ihi;
				halves(iv, ilo, ihi);
				iv = ilo;
				ib = 32;
			}

			dyn += " + " + sint(ib, iv);
			if (size != 1)
				dyn += " * " + num(size);
		}

		if (off > 0)
			dyn += " + " + snum(off);
		else if (off < 0)
			dyn += " - " + snum(-off);

		if (*dyn.c())
			expr = "(" + operand(0) + dyn + ")";
		else
			expr = operand(0);
	} break;

	case LLVMAlloca: {
		uint32_t align = LLVMGetAlignment(insn);
		if (!align)
			align = 1;

		uint64_t size = LLVMABISizeOfType(dl, LLVMGetAllocatedType(insn));
		l3::string bytes = num(size);

		LLVMValueRef count = LLVMGetOperand(insn, 0);
		if (!LLVMIsAConstantInt(count) || LLVMConstIntGetZExtValue(count) != 1) {
			l3::string clo, chi;
			halves(liftValue(count), clo, chi);
			bytes = clo + " * " + num(size);
		}

		fprintf(out, "_msp += (-_msp) %% %u\n", align);
		indent();
		resultingInsn("%s", "_msp");
		fputc('\n', out);
		indent();
		fprintf(out, "_msp += %s", bytes.c());
		return;
	}

	case LLVMLoad: {
		LLVMValueRef ptr = LLVMGetOperand(insn, 0);

		if (isi64(ty)) {
			LLVMTypeRef i32 = LLVMInt32TypeInContext(LLVMGetTypeContext(ty));
			const l3::string& addr = liftValue(ptr);

			resultingInsn64("%s, %s", vmread(i32, false, addr).c(), vmread(i32, false, "(" + addr + " + 4)").c()); // Hi-C LoLz!
			return;
		}

		l3::string val = vmread(ty, false, liftValue(ptr));
		if (LLVMGetTypeKind(ty) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(ty) == 1)
			val = "(" + val + " ~= 0)";

		resultingInsn("%s", val.c());
		return;
	}

	case LLVMStore: {
		LLVMValueRef val = LLVMGetOperand(insn, 0);
		LLVMValueRef ptr = LLVMGetOperand(insn, 1);

		LLVMTypeRef vty = LLVMTypeOf(val);
		l3::string v = liftValue(val);

		if (isi64(vty)) {
			LLVMTypeRef i32 = LLVMInt32TypeInContext(LLVMGetTypeContext(vty));
			const l3::string& addr = liftValue(ptr);

			l3::string lo, hi;
			halves(v, lo, hi);

			vmwrite(i32, false, addr, lo);
			fputc('\n', out);
			indent();
			vmwrite(i32, false, "(" + addr + " + 4)", hi);
			return;
		}

		if (LLVMGetTypeKind(vty) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(vty) == 1)
			v = "(" + v + " and 1 or 0)";

		vmwrite(vty, false, liftValue(ptr), v);
		return;
	}

	case LLVMCall: {
		LLVMValueRef callee = LLVMGetCalledValue(insn);
		bool isvoid = LLVMGetTypeKind(ty) == LLVMVoidTypeKind;

		l3::string args;
		uint32_t count = LLVMGetNumArgOperands(insn);
		for (uint32_t i = 0; i < count; i++) {
			if (i) args += ", ";
			args += liftValue(LLVMGetOperand(insn, i));
		}

		l3::string target;
		if (LLVMIsAFunction(callee)) {
			size_t length = 0;
			const l3::string& name = lname(LLVMGetValueName2(callee, &length));

			if (name == "llvm_va_start_p0") {
				LLVMValueRef func = LLVMGetBasicBlockParent(bb);
				uint32_t ngp = 0;
				for (LLVMValueRef p = LLVMGetFirstParam(func); p; p = LLVMGetNextParam(p)) {
					LLVMTypeKind kind = LLVMGetTypeKind(LLVMTypeOf(p));
					if (kind == LLVMIntegerTypeKind || kind == LLVMPointerTypeKind)
						ngp++;
				}

				fprintf(out, "llvm_va_start_p0(%s, _msp, %u, ...)", args.c(), ngp);
				return;
			}

			target = l3::string(name, length);
		} else
			target = "_functab[" + liftValue(callee) + "]";

		if (isvoid)
			fprintf(out, "%s(%s)", target.c(), args.c());
		else if (isi64(ty))
			resultingInsn64("%s(%s)", target.c(), args.c());
		else
			resultingInsn("%s(%s)", target.c(), args.c());
		return;
	}

	case LLVMExtractValue: {
		expr = operand(0);

		uint32_t count = LLVMGetNumIndices(insn);
		const unsigned* indices = LLVMGetIndices(insn);
		for (uint32_t i = 0; i < count; i++)
			expr += "[" + num(indices[i] + 1) + "]";
	} break;

	case LLVMInsertValue: {
		if (LLVMGetNumIndices(insn) != 1)
			break;

		l3::string agg = operand(0);
		if (!strcmp(agg.c(), "nil"))
			agg = "{}";

		resultingInsn("table.clone(%s)", agg.c());
		fputc('\n', out);
		indent();
		fprintf(out, "%s[%u] = %s", liftValue(insn).c(), LLVMGetIndices(insn)[0] + 1, operand(1).c());
		return;
	}

	case LLVMExtractElement: {
		l3::string lo, hi;
		halves(operand(1), lo, hi);
		expr = operand(0) + "[" + lo + " + 1]";
	} break;

	case LLVMInsertElement: {
		l3::string vec = operand(0);
		if (!strcmp(vec.c(), "nil"))
			vec = "{}";

		resultingInsn("table.clone(%s)", vec.c());
		fputc('\n', out);
		indent();
		l3::string lo, hi;
		halves(operand(2), lo, hi);
		fprintf(out, "%s[%s + 1] = %s", liftValue(insn).c(), lo.c(), operand(1).c());
		return;
	}

	case LLVMAtomicRMW: {
		if (isi64(ty)) {
			fputs("-- 64 bit atomicrmw is unsupported", out);
			return;
		}

		const l3::string& addr = operand(0);
		const l3::string& val = operand(1);

		resultingInsn("%s", vmread(ty, false, addr).c());
		const l3::string& old = liftValue(insn);

		uint32_t bits = intbits(ty);
		l3::string next;
		switch (LLVMGetAtomicRMWBinOp(insn)) {
		case LLVMAtomicRMWBinOpXchg: next = val; break;
		case LLVMAtomicRMWBinOpAdd: next = intbin(LLVMAdd, bits, old, val); break;
		case LLVMAtomicRMWBinOpSub: next = intbin(LLVMSub, bits, old, val); break;
		case LLVMAtomicRMWBinOpAnd: next = intbin(LLVMAnd, bits, old, val); break;
		case LLVMAtomicRMWBinOpOr: next = intbin(LLVMOr, bits, old, val); break;
		case LLVMAtomicRMWBinOpXor: next = intbin(LLVMXor, bits, old, val); break;
		case LLVMAtomicRMWBinOpFAdd: next = "(" + old + " + " + val + ")"; break;
		case LLVMAtomicRMWBinOpFSub: next = "(" + old + " - " + val + ")"; break;
		default: break;
		}

		fputc('\n', out);
		indent();
		if (*next.c())
			vmwrite(ty, false, addr, next);
		else
			fputs("-- unsupported atomicrmw op", out);
		return;
	}

	case LLVMAtomicCmpXchg: {
		LLVMTypeRef vty = LLVMTypeOf(LLVMGetOperand(insn, 1));
		if (isi64(vty)) {
			fputs("-- 64 bit cmpxchg is unsupported", out);
			return;
		}

		const l3::string& addr = operand(0);

		resultingInsn("{%s, false}", vmread(vty, false, addr).c());
		const l3::string& self = liftValue(insn);

		fputc('\n', out);
		indent();
		fprintf(out, "%s[2] = %s[1] == %s", self.c(), self.c(), operand(1).c());
		fputc('\n', out);
		indent();
		fprintf(out, "if %s[2] then ", self.c());
		vmwrite(vty, false, addr, operand(2));
		fputs(" end", out);
		return;
	}

	case LLVMFence: {
		fputs("-- fence", out);
		return;
	}

	default:
		break;
	}

	if (!expr.empty()) {
		if (isi64(ty))
			resultingInsn64("%s", expr.c());
		else
			resultingInsn("%s", expr.c());
		return;
	}

	fprintf(out, "-- %s", llstrvalue(insn).c());
}
#undef resultingInsn64
#undef resultingInsn
#undef operand
