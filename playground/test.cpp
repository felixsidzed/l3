#include <cstdio>
#include <cstdint>

int main(int argc, char** argv) {
	printf("argc = %d | argv = 0x%x\n", argc, (uint32_t)(uintptr_t)argv);
	for (int i = 0; i < argc; i++)
		printf("  #%d: %s\n", i, argv[i]);
	return 0;
}
