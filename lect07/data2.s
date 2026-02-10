section .data
    num DW 5

section .text
global _start

_start:
    mov eax, 1 
    mov ebx, [num]  ; exit code = VALUE of 'num' 
    int 0x80 
