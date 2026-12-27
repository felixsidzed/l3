#include <cstdio>
#include <stdarg.h>

__attribute__((noinline)) int test(int count, ...) {
	va_list ap;
	va_start(ap, count);

	int a = va_arg(ap, int);
	int b = va_arg(ap, int);
	printf("a=%u b=%u\n", a, b);

	va_end(ap);
	return a + b;
}

int main() {
	int bbb = test(2, 6, 7);
	printf("%d\n", bbb);
	return bbb;
}
