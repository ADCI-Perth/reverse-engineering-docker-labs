# mystery1.s  (CYB307 Week 3: Guess the C)
# C signature: int mystery1(int a, int b)
# Compiled for x86-64 at -O0 by: x86_64-linux-gnu-gcc (Debian 16.2.0-5) 16.2.0
# Check a guess:  guess-check 1 yourfile.c

mystery1:
    push rbp
    mov rbp, rsp
    mov DWORD PTR [rbp-4], edi
    mov DWORD PTR [rbp-8], esi
    mov eax, DWORD PTR [rbp-4]
    lea edx, [0+rax*4]
    mov eax, DWORD PTR [rbp-8]
    add eax, edx
    pop rbp
    ret
