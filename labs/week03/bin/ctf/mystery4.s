# mystery4.s  (CYB307 Week 3: Guess the C)
# C signature: int mystery4(const char *s)
# Compiled for x86-64 at -O0 by: x86_64-linux-gnu-gcc (Debian 16.2.0-5) 16.2.0
# Check a guess:  guess-check 4 yourfile.c

mystery4:
    push rbp
    mov rbp, rsp
    mov QWORD PTR [rbp-24], rdi
    mov DWORD PTR [rbp-4], 0
    jmp L1
L2:
    add DWORD PTR [rbp-4], 1
L1:
    mov eax, DWORD PTR [rbp-4]
    movsxd rdx, eax
    mov rax, QWORD PTR [rbp-24]
    add rax, rdx
    movzx eax, BYTE PTR [rax]
    test al, al
    jne L2
    mov eax, DWORD PTR [rbp-4]
    pop rbp
    ret
