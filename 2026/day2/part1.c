#include <stdio.h>

int main(int argc, char **argv) {
    if (argc != 2) return 1;

    FILE *fp = fopen(argv[1], "r");
    if (!fp) return 1;

    char *pattern = "roygbv";
    int ch;
    long long pos = 0;

    while ((ch = fgetc(fp)) != EOF) {
        if (ch == '\n' || ch == '\r') continue;

        do {
            pos++;
        } while (pattern[pos % 6] != ch);
    }

    fclose(fp);

    printf("%lld\n", pos);

    return 0;
}
