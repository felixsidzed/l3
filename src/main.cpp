#include <cerrno>
#include <cstdio>
#include <string>
#include <cstring>
#include <filesystem>

#include <llvm-c/Core.h>
#include <llvm-c/IRReader.h>

#include "lifter.h"

namespace fs = std::filesystem;

int main(int argc, char** argv) {
	if (argc < 3) {
		printf("usage: %s <outdir> <input1.ll> [input2.ll ...]\n", argv[0]);
		return 1;
	}

	const fs::path outdir = fs::absolute(argv[1]);
	fs::create_directories(outdir);

	Lifter lifter;
	LLVMContextRef context = LLVMContextCreate();
	for (int i = 2; i < argc; i++) {
		const fs::path input = argv[i];
		const fs::path output = outdir / input.filename().replace_extension(".luau");

		char* error = NULL;
		LLVMMemoryBufferRef buffer;
		if (LLVMCreateMemoryBufferWithContentsOfFile(input.string().c_str(), &buffer, &error)) {
			fprintf(stderr, "%s: file error (input): %s\n", input.string().c_str(), error);
			LLVMDisposeMessage(error);
			return 1;
		}

		LLVMModuleRef M = NULL;
		if (LLVMParseIRInContext2(context, buffer, &M, &error)) {
			fprintf(stderr, "%s: IR error: %s\n", input.string().c_str(), error);
			LLVMDisposeMessage(error);
			LLVMDisposeMemoryBuffer(buffer);
			return 1;
		}

		LLVMDisposeMemoryBuffer(buffer);

		FILE* out = fopen(output.string().c_str(), "wb");
		if (!out) {
			fprintf(stderr, "%s: file error (output): %s\n", output.string().c_str(), strerror(errno));
			return 1;
		}

		lifter.out = out;
		try {
			lifter.liftModule(M);
		} catch (const std::exception& e) {
			LLVMDisposeModule(M);
			fprintf(stderr, "%s: transpile error: %s\n", input.string().c_str(), e.what());
			return 1;
		}
		LLVMDisposeModule(M);

		lifter.out = nullptr;
		fclose(out);

		//lifter.funcIds.clear();
		lifter.insnResult.clear();

		lifter.loops.clear();
		lifter.emitted.clear();
		lifter.blocks.clear();
		lifter.bbIndex.clear();
	}

	LLVMContextDispose(context);
	return 0;
}
