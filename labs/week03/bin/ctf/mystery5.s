# mystery5.s  (CYB307 Week 3: Guess the C)
# C signature: int mystery5(int score)
# Compiled for x86-64 at -O0 by: x86_64-linux-gnu-gcc (Debian 16.2.0-5) 16.2.0
# Check a guess:  guess-check 5 yourfile.c

mystery5:
    push rbp
    mov rbp, rsp
    mov DWORD PTR [rbp-4], edi
    cmp DWORD PTR [rbp-4], 79
    jle L1
    mov eax, 3
    jmp L2
L1:
    cmp DWORD PTR [rbp-4], 64
    jle L3
    mov eax, 2
    jmp L2
L3:
    cmp DWORD PTR [rbp-4], 49
    jle L4
    mov eax, 1
    jmp L2
L4:
    mov eax, 0
L2:
    pop rbp
    ret
