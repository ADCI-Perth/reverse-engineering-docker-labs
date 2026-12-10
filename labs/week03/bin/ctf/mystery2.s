# mystery2.s  (CYB307 Week 3: Guess the C)
# C signature: int mystery2(int x)
# Compiled for x86-64 at -O0 by: x86_64-linux-gnu-gcc (Debian 16.2.0-5) 16.2.0
# Check a guess:  guess-check 2 yourfile.c

mystery2:
    push rbp
    mov rbp, rsp
    mov DWORD PTR [rbp-4], edi
    cmp DWORD PTR [rbp-4], 100
    jle L1
    mov eax, DWORD PTR [rbp-4]
    sub eax, 100
    jmp L2
L1:
    mov eax, 0
L2:
    pop rbp
    ret
