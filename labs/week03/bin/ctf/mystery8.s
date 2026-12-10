# mystery8.s  (CYB307 Week 3: Guess the C)
# C signature: int mystery8(int v, int lo, int hi)
# Compiled for ARM64 at -O1 by: aarch64-linux-gnu-gcc (Debian 16.2.0-3) 16.2.0
# Check a guess:  guess-check 8 yourfile.c

mystery8:
    cmp w0, w1
    blt L1
    cmp w0, w2
    csel w0, w0, w2, le
L2:
    ret
L1:
    mov w0, w1
    b L2
