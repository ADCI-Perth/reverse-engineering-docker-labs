# mystery7.s  (CYB307 Week 3: Guess the C)
# C signature: unsigned int mystery7(const unsigned char *p, int len)
# Compiled for x86-64 at -O2 by: x86_64-linux-gnu-gcc (Debian 16.2.0-5) 16.2.0
# Check a guess:  guess-check 7 yourfile.c

mystery7:
    test esi, esi
    jle L1
    mov esi, esi
    xor eax, eax
    add rsi, rdi
L2:
    mov edx, eax
    add rdi, 1
    sal edx, 5
    sub edx, eax
    movzx eax, BYTE PTR [rdi-1]
    add eax, edx
    cmp rdi, rsi
    jne L2
    ret
L1:
    xor eax, eax
    ret
