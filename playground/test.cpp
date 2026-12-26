#include <cstdlib>

int main(int argc, char** argv) {
	volatile int* p = (volatile int*)malloc(sizeof(argv));
	*p = argc;
	return (int)(unsigned long long)p;
}
