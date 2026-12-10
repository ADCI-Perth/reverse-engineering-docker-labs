# mystery3.s  (CYB307 Week 3: Guess the C)
# C signature: int mystery3(int n)
# Compiled for x86-64 at -O0 by: x86_64-linux-gnu-gcc (Debian 16.2.0-5) 16.2.0
# Check a guess:  guess-check 3 yourfile.c

mystery3:
    push rbp
    mov rbp, rsp
    mov DWORD PTR [rbp-20], edi
    mov DWORD PTR [rbp-4], 0
    mov DWORD PTR [rbp-8], 1
    jmp L1
L2:
    mov eax, DWORD PTR [rbp-8]
    add DWORD PTR [rbp-4], eax
    add DWORD PTR [rbp-8], 1
L1:
    mov eax, DWORD PTR [rbp-8]
    cmp eax, DWORD PTR [rbp-20]
    jle L2
    mov eax, DWORD PTR [rbp-4]
    pop rbp
    ret
