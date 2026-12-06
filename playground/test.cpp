#include <stdio.h>

int main(void) {
    FILE* fp = fopen("output.txt", "w");
    char buffer[64];

    printf("hi2\n");
    puts("qwertyuiop");
    putchar('A');
    putchar('\n');

    snprintf(buffer, sizeof(buffer), "42 = %d\n", 42);
    fprintf(stdout, "%s", buffer);

    perror("file status");
    fputs("lorem ipsum dolor sit amen o algo\n", fp);
    fprintf(fp, "muber: %d\n", 123);

    fclose(fp);
    return 0;
}
