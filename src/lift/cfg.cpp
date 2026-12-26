#include "lifter.h"

#include <cassert>
#include <llvm-c/Core.h>

#define bbidx(bb) (*bbIndex.find((bb)))

bool Lifter::isHeader(LLVMBasicBlockRef bb) {
	uint32_t idx = bbidx(bb);
	for (uint32_t i = idx; i < blocks.size; i++) {
		for (uint32_t n = 0; n < nsucc(blocks[i]); n++) {
			if (succ(blocks[i], n) == bb)
				return true;
		}
	}
	return false;
}

l3::vector<bool> Lifter::reach(LLVMBasicBlockRef from, uint32_t lo, uint32_t hi) {
	l3::vector<bool> seen;
	l3::vector<LLVMBasicBlockRef> work;

	for (uint32_t i = 0; i < blocks.size; i++)
		seen.push(false);

	if (bbidx(from) >= lo && bbidx(from) <= hi)
		work.push(from);

	while (work.size) {
		LLVMBasicBlockRef bb = work[work.size - 1];
		work.pop();

		uint32_t i = bbidx(bb);
		if (seen[i]) continue;
		seen[i] = true;

		for (uint32_t n = 0; n < nsucc(bb); n++) {
			LLVMBasicBlockRef s = succ(bb, n);
			uint32_t j = bbidx(s);
			if (j > i && j >= lo && j <= hi)
				work.push(s);
		}
	}
	return seen;
}

void Lifter::emitBody(LLVMBasicBlockRef bb) {
	uint32_t idx = bbidx(bb);
	duplicateBlock |= emitted[idx];
	emitted[idx] = true;

	LLVMValueRef insn = LLVMGetFirstInstruction(bb);
	LLVMValueRef term = LLVMGetBasicBlockTerminator(bb);
	while (insn && insn != term) {
		if (LLVMGetInstructionOpcode(insn) != LLVMPHI) {
			indent();
			//fprintf(out, "--[[%s ]] ", llstrvalue(insn).c());
			liftInsn(bb, insn);
			fputc('\n', out);
		}
		insn = LLVMGetNextInstruction(insn);
	}
}

void Lifter::emitEdge(LLVMBasicBlockRef from, LLVMBasicBlockRef to) {
	l3::string lhs, rhs;

	for (LLVMValueRef phi = LLVMGetFirstInstruction(to); phi && LLVMGetInstructionOpcode(phi) == LLVMPHI; phi = LLVMGetNextInstruction(phi)) {
		for (uint32_t i = 0; i < LLVMCountIncoming(phi); i++) {
			if (LLVMGetIncomingBlock(phi, i) != from) continue;

			LLVMValueRef v = LLVMGetIncomingValue(phi, i);
			uint32_t id = ssavar(phi);
			LLVMTypeRef ty = LLVMTypeOf(phi);

			if (!lhs.empty()) {
				lhs = lhs + ", ";
				rhs = rhs + ", ";
			}

			if (LLVMGetTypeKind(ty) == LLVMIntegerTypeKind && LLVMGetIntTypeWidth(ty) == 64)
				lhs = lhs + vname(id, 0) + ", " + vname(id, 1);
			else
				lhs = lhs + vname(id);
			rhs = rhs + liftValue(v);
			break;
		}
	}

	if (!lhs.empty()) {
		indent();
		fprintf(out, "%s = %s\n", lhs.c(), rhs.c());
	}
}

LLVMBasicBlockRef Lifter::emitIf(LLVMBasicBlockRef bb, bool tail) {
	LLVMValueRef term = LLVMGetBasicBlockTerminator(bb);
	const l3::string& cond = liftValue(LLVMGetCondition(term));

	LLVMBasicBlockRef t = succ(bb, 0);
	LLVMBasicBlockRef f = succ(bb, 1);

	uint32_t lo = 0, hi = (uint32_t)blocks.size - 1;
	if (loops.size) {
		lo = bbidx(loops[loops.size - 1].header);
		hi = bbidx(loops[loops.size - 1].latch);
	}

	l3::vector<bool> rt = reach(t, lo, hi);
	l3::vector<bool> rf = reach(f, lo, hi);

	LLVMBasicBlockRef merge = nullptr;
	for (uint32_t i = lo; i <= hi; i++) {
		if (rt[i] && rf[i]) {
			merge = blocks[i];
			break;
		}
	}

	bool childTail = merge ? false : tail;

	indent();
	fprintf(out, "if %s then\n", cond.c());
	depth++;
	emitEdge(bb, t);
	if (t != merge) emitRegion(t, merge, childTail);
	depth--;

	if (f != merge || hasPhi(f)) {
		indent();
		fputs("else\n", out);
		depth++;
		emitEdge(bb, f);
		if (f != merge) emitRegion(f, merge, childTail);
		depth--;
	}

	indent();
	fputs("end\n", out);

	return merge;
}

LLVMBasicBlockRef Lifter::emitLoop(LLVMBasicBlockRef header) {
	uint32_t lo = bbidx(header), hi = lo;
	for (uint32_t i = lo; i < blocks.size; i++) {
		for (uint32_t n = 0; n < nsucc(blocks[i]); n++) {
			if (succ(blocks[i], n) == header)
				hi = i;
		}
	}

	LLVMBasicBlockRef latch = blocks[hi];
	// TODO: ??????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????
	auto inLoop = [&](LLVMBasicBlockRef b) { return bbidx(b) >= lo && bbidx(b) <= hi; };

	LLVMValueRef hterm = LLVMGetBasicBlockTerminator(header);
	LLVMValueRef lterm = LLVMGetBasicBlockTerminator(latch);

	Loop lp = { false, header, latch, nullptr };

	if (LLVMGetInstructionOpcode(hterm) == LLVMCondBr && inLoop(succ(header, 0)) != inLoop(succ(header, 1))) {
		bool trueIn = inLoop(succ(header, 0));
		LLVMBasicBlockRef body = trueIn ? succ(header, 0) : succ(header, 1);
		lp.exit = trueIn ? succ(header, 1) : succ(header, 0);

		indent();
		fputs("while true do\n", out);
		depth++;
		emitBody(header);

		indent();
		fprintf(out, trueIn ? "if not (%s) then\n" : "if %s then\n", liftValue(LLVMGetCondition(hterm)).c());
		depth++;
		emitEdge(header, lp.exit);
		indent();
		fputs("break\n", out);
		depth--;
		indent();
		fputs("end\n", out);

		emitEdge(header, body);
		loops.push(lp);
		emitRegion(body, nullptr, true);
		loops.pop();

		depth--;
		indent();
		fputs("end\n", out);
		return lp.exit;
	} else if (LLVMGetInstructionOpcode(lterm) == LLVMCondBr && (succ(latch, 0) == header) != (succ(latch, 1) == header)) {
		bool trueBack = succ(latch, 0) == header;
		lp.exit = trueBack ? succ(latch, 1) : succ(latch, 0);
		lp.repeat = true;

		indent();
		fputs("repeat\n", out);
		depth++;
		loops.push(lp);
		emitRegion(header, nullptr, true, true);
		loops.pop();
		depth--;

		indent();
		fprintf(out, trueBack ? "until not (%s)\n" : "until %s\n", liftValue(LLVMGetCondition(lterm)).c());
		return lp.exit;
	}

	for (uint32_t i = lo; i <= hi && !lp.exit; i++) {
		for (uint32_t n = 0; n < nsucc(blocks[i]); n++) {
			if (!inLoop(succ(blocks[i], n))) {
				lp.exit = succ(blocks[i], n);
				break;
			}
		}
	}

	indent();
	fputs("while true do\n", out);
	depth++;
	loops.push(lp);
	emitRegion(header, nullptr, true, true);
	loops.pop();
	depth--;
	indent();
	fputs("end\n", out);
	return lp.exit;
}

void Lifter::emitRegion(LLVMBasicBlockRef bb, LLVMBasicBlockRef stop, bool tail, bool entry) {
	while (bb && bb != stop) {
		if (duplicateBlock) return;
		if (loops.size) {
			Loop& lp = loops[loops.size - 1];

			if (lp.repeat && bb == lp.latch) {
				emitBody(bb);

				LLVMValueRef lterm = LLVMGetBasicBlockTerminator(bb);
				if (hasPhi(lp.header) || hasPhi(lp.exit)) {
					bool trueBack = succ(bb, 0) == lp.header;
					indent();
					fprintf(out, trueBack ? "if %s then\n" : "if not (%s) then\n", liftValue(LLVMGetCondition(lterm)).c());
					depth++;
					emitEdge(bb, lp.header);
					depth--;
					indent();
					fputs("else\n", out);
					depth++;
					emitEdge(bb, lp.exit);
					depth--;
					indent();
					fputs("end\n", out);
				}
				return;
			}

			if (bb == lp.header && !entry) {
				if (!tail) {
					indent();
					fputs("continue\n", out);
				}
				return;
			}

			if (bb == lp.exit) {
				indent();
				fputs("break\n", out);
				return;
			}
		}

		if (!entry && isHeader(bb)) {
			bb = emitLoop(bb);
			continue;
		}
		entry = false;

		emitBody(bb);

		LLVMValueRef term = LLVMGetBasicBlockTerminator(bb);
		switch (LLVMGetInstructionOpcode(term)) {
		case LLVMCondBr:
			bb = emitIf(bb, tail);
			break;
		case LLVMUncondBr: {
			LLVMBasicBlockRef s = succ(bb, 0);
			emitEdge(bb, s);
			bb = s;
		} break;

		case LLVMRet:
		case LLVMUnreachable:
			indent();
			liftInsn(bb, term);
			fputc('\n', out);
			return;

		case LLVMSwitch: {
			LLVMBasicBlockRef def = succ(bb, 0);
			LLVMValueRef v = LLVMGetOperand(term, 0);
			LLVMValueRef term = LLVMGetBasicBlockTerminator(bb);
			uint32_t lo = 0, hi = (uint32_t)blocks.size - 1;
			if (loops.size) {
				lo = bbidx(loops[loops.size - 1].header);
				hi = bbidx(loops[loops.size - 1].latch);
			}

			l3::vector<uint32_t> hits;
			for (uint32_t i = 0; i < blocks.size; i++)
				hits.push(0);
			for (uint32_t n = 0; n < nsucc(bb); n++) {
				bool dup = false;
				for (uint32_t m = 0; m < n; m++)
					dup |= succ(bb, m) == succ(bb, n);
				if (dup) continue;
				l3::vector<bool> r = reach(succ(bb, n), lo, hi);
				for (uint32_t i = lo; i <= hi; i++)
					hits[i] += r[i];
			}

			LLVMBasicBlockRef merge = nullptr;
			uint32_t best = 1;
			for (uint32_t i = lo; i <= hi; i++) {
				if (hits[i] > best) {
					best = hits[i];
					merge = blocks[i];
				}
			}

			bool childTail = merge ? false : tail;
			bool first = true;
			char buf[128];

			for (uint32_t n = 1; n < nsucc(bb); n++) {
				LLVMBasicBlockRef s = succ(bb, n);
				bool skip = s == def;
				for (uint32_t m = 1; m < n; m++)
					skip |= succ(bb, m) == s;
				if (skip) continue;

				l3::string cond;
				for (uint32_t m = n; m < nsucc(bb); m++) {
					if (succ(bb, m) != s) continue;
					if (!cond.empty()) cond = cond + " or ";

					LLVMValueRef c = LLVMGetSwitchCaseValue(term, m);
					if (is64(LLVMTypeOf(v))) {
						uint64_t x = LLVMConstIntGetZExtValue(c);
						uint32_t id = ssavar(v);
						snprintf(buf, sizeof(buf), "%s == %llu and %s == %llu", vname(id, 0).c(), (unsigned long long)(x & 0xffffffffull), vname(id, 1).c(), (unsigned long long)(x >> 32));
						cond = cond + buf;
					} else {
						cond = cond + liftValue(v);
						cond = cond + " == ";
						cond = cond + liftValue(c);
					}
				}

				indent();
				fprintf(out, first ? "if %s then\n" : "elseif %s then\n", cond.c());
				first = false;
				depth++;
				emitEdge(bb, s);
				if (s != merge) emitRegion(s, merge, childTail);
				depth--;
			}

			if (first || def != merge || hasPhi(def)) {
				indent();
				fputs(first ? "do\n" : "else\n", out);
				depth++;
				emitEdge(bb, def);
				if (def != merge) emitRegion(def, merge, childTail);
				depth--;
			}

			indent();
			fputs("end\n", out);
			bb = merge;
		} break;

		default:
			assert(false && "unsupported terminator");
			return;
		}
	}
}

void Lifter::emitCfg(LLVMBasicBlockRef entry) {
	FILE* real = out;
	uint32_t d = depth;
	out = tmpfile();
	assert(out);
	duplicateBlock = false;
	emitRegion(entry, nullptr, true);

	FILE* tmp = out;
	out = real;
	depth = d;
	if (!duplicateBlock) {
		rewind(tmp);
		for (int c; (c = fgetc(tmp)) != EOF;)
			fputc(c, out);
		fclose(tmp);
		return;
	}
	fclose(tmp);

	auto jump = [&](LLVMBasicBlockRef from, LLVMBasicBlockRef to) {
		emitEdge(from, to);
		indent();
		fprintf(out, "__PC = %u\n", (uint32_t)bbidx(to));
	};

	indent();
	fprintf(out, "local __PC = %u\n", (uint32_t)bbidx(entry));
	indent();
	fputs("while true do\n", out);
	depth++;

	for (uint32_t i = 0; i < blocks.size; i++) {
		LLVMBasicBlockRef bb = blocks[i];
		LLVMValueRef term = LLVMGetBasicBlockTerminator(bb);

		indent();
		fprintf(out, i ? "elseif __PC == %u then\n" : "if __PC == %u then\n", i);
		depth++;
		emitBody(bb);

		switch (LLVMGetInstructionOpcode(term)) {
		case LLVMUncondBr:
			jump(bb, succ(bb, 0));
			break;
		case LLVMCondBr:
			indent();
			fprintf(out, "if %s then\n", liftValue(LLVMGetCondition(term)).c());
			depth++;
			jump(bb, succ(bb, 0));
			depth--;
			indent();
			fputs("else\n", out);
			depth++;
			jump(bb, succ(bb, 1));
			depth--;
			indent();
			fputs("end\n", out);
			break;
		case LLVMSwitch: {
			LLVMValueRef v = LLVMGetOperand(term, 0);
			LLVMBasicBlockRef def = succ(bb, 0);
			bool first = true;
			char buf[128];

			for (uint32_t n = 1; n < nsucc(bb); n++) {
				LLVMBasicBlockRef s = succ(bb, n);
				bool skip = s == def;
				for (uint32_t m = 1; m < n; m++)
					skip |= succ(bb, m) == s;
				if (skip) continue;

				l3::string cond;
				for (uint32_t m = n; m < nsucc(bb); m++) {
					if (succ(bb, m) != s) continue;
					if (!cond.empty()) cond = cond + " or ";

					LLVMValueRef c = LLVMGetSwitchCaseValue(term, m);
					if (is64(LLVMTypeOf(v))) {
						uint64_t x = LLVMConstIntGetZExtValue(c);
						uint32_t id = ssavar(v);
						snprintf(buf, sizeof(buf), "v%ulo == %llu and v%uhi == %llu", id, (unsigned long long)(x & 0xffffffffull), id, (unsigned long long)(x >> 32));
						cond = cond + buf;
					} else {
						cond = cond + liftValue(v);
						cond = cond + " == ";
						cond = cond + liftValue(c);
					}
				}

				indent();
				fprintf(out, first ? "if %s then\n" : "elseif %s then\n", cond.c());
				first = false;
				depth++;
				jump(bb, s);
				depth--;
			}

			indent();
			fputs(first ? "do\n" : "else\n", out);
			depth++;
			jump(bb, def);
			depth--;
			indent();
			fputs("end\n", out);
		} break;
		default:
			indent();
			liftInsn(bb, term);
			fputc('\n', out);
		}
		depth--;
	}

	indent();
	fputs("end\n", out);
	depth--;
	indent();
	fputs("end\n", out);
}
