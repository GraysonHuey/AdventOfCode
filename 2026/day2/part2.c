#include <stdio.h>

int main(int argc, char **argv) {
    FILE *fp = fopen(argv[1], "r");
    if (!fp) return 1;

    int counts[6] = {0};
    char *colors = "roygbv";
    int ch;

    while ((ch = fgetc(fp)) != EOF) {
        for (int i = 0; i < 6; i++) {
            if (ch == colors[i]) counts[i]++;
        }
    }

    fclose(fp);

    long long pos = 0;

    while (true) {
        int best = -1;
        int distance = 0;

        for (int i = 0; i < 6; i++) {
            if (counts[i] == 0) continue;

            int d = (i - pos % 6 + 6) % 6;
            if (d == 0) d = 6;

            if (d > distance) {
                distance = d;
                best = i;
            }
        }

        if (best == -1) break;

        pos += distance;
        counts[best]--;
    }

    printf("%lld\n", pos);
    return 0;
}
