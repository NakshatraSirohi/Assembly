section .data

    ; DB  - Define Byte      (1 byte, 8 bits)
    ; DW  - Define Word      (2 bytes, 16 bits)
    ; DD  - Define Dword     (4 bytes, 32 bits)
    ; DQ  - Define Qword     (8 bytes, 64 bits)
    ; DT  - Define Tword     (10 bytes, 80 bits, used mainly for x87 80-bit floats)

    ; These directives only reserve and initialize raw bytes.
    ; They do NOT define semantic types (int, char, string). The CPU only sees bytes.

    ; Define a 16-bit variable named 'num' containing the value 5.
    num DW 5


section .text
global _start

_start:
    ; Linux 32-bit system call mechanism:
    ; eax = syscall number
    ; ebx = arguments
    ; INT 0x80 triggers the kernel to execute the syscall.

    mov eax, 1          ; sys_exit (system call number 1)
    mov ebx, num        ; exit code = ADDRESS of 'num' (incorrect use, but valid instruction)

    int 0x80            ; enter kernel mode and execute sys_exit
