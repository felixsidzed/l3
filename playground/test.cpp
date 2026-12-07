#include <stdio.h>
#include <stdint.h>

int main() {
	int64_t a = 5000000000ll;
	int64_t b = 3000000000ll;
	int64_t sum = a + b;
	int64_t product = a * b;

	printf("Sum: %lld\n", (long long)sum);
	printf("Product: %llu\n", (long long)product);

	return 0;
}
