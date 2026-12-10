# mystery6.s  (CYB307 Week 3: Guess the C)
# C signature: int mystery6(int x)
# Compiled for x86-64 at -O2 by: x86_64-linux-gnu-gcc (Debian 16.2.0-5) 16.2.0
# Check a guess:  guess-check 6 yourfile.c

mystery6:
    mov edx, edi
    lea eax, [rdi+rdi*8]
    shr edx, 31
    add edx, edi
    sar edx
    add eax, edx
    ret
