I64 Solve(U8 *barcode) {
    I64 len = StrLen(barcode);

    for (I64 pattern = 1; pattern <= len; pattern++) {
        Bool valid = TRUE;

        for (I64 i = 0; i < pattern; i++) {
            U8 color = '?';

            for (I64 j = i; j < len; j += pattern) {
                if (barcode[j] == '?') { continue; }

                if (color == '?') {
		   color = barcode[j];
		} else if (color != barcode[j]) {
                    valid = FALSE;
                    break;
                }
            }

            if (!valid) { break; }
        }

        if (valid) { return pattern; }
    }

    return len;
}

U0 Main(I32 argc, U8 **argv) {
    if (argc != 2) { return; }

    U8 *buf = FileRead(argv[1]);
    if (!buf) { return; }

    I64 total = 0;
    I64 start = 0;

    for (I64 i = 0; ; i++) {
        if (buf[i] == '\n' || buf[i] == 0) {
            U8 saved = buf[i];
            buf[i] = 0;

            if (i > start) {
                if (buf[i - 1] == '\r') {
		   buf[i - 1] = 0;
		}

                I64 result = Solve(&buf[start]);

                total += result;
            }

            if (saved == 0) { break; }

            start = i + 1;
        }
    }

    "%d\n", total;

    Free(buf);
}