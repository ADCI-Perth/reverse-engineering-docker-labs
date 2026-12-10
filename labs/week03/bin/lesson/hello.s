# hello.s: print one line, then exit. x86-64 Linux, Intel syntax.
# Lines starting with # are comments. Lines starting with a dot are notes for the assembler.

        .intel_syntax noprefix

        .section .rodata
msg:    .ascii "Hello from assembly!\n"
        len = . - msg              # the assembler counts the bytes for us

        .text
        .globl _start
_start:                            # Linux starts the program here
        mov     eax, 1             # system call 1 = write
        mov     edi, 1             # where to: 1 = the screen (stdout)
        lea     rsi, [rip + msg]   # what: the address of the text
        mov     edx, len           # how many bytes
        syscall                    # ask Linux to do it

        mov     eax, 60            # system call 60 = exit
        xor     edi, edi           # exit code 0 (xor a register with itself = 0)
        syscall
