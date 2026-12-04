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

    I64 len = StrLen(buf);
    I64 write = 0;

    for (I64 read = 0; read < len; read++) {
        if (buf[read] != '\n' && buf[read] != '\r') {
            buf[write] = buf[read];
            write++;
        }
    }

    buf[write] = 0;

    I64 result = Solve(buf);

    "%d\n", result;

    Free(buf);
}