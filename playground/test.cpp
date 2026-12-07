#include <cstdint>

__attribute__((noinline)) int foo(int x, int y, volatile int* cond) {
	int result;

	if (*cond)
		result = x;
	else
		result = y;

	return result + 1;
}

int main(int argc, char** argv) {
	volatile int cond = argv != nullptr;
	return foo(argc, (int)(uintptr_t)argv, &cond);
}
