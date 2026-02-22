section .data

section .text
global _start

_start:
    MOV eax, 3
    MOV ebx, 5
    SUB eax, ebx
    MOV ebx, 2      ; now ebx holds +2
    ADD eax, ebx    ; -2 + 2 = 0
    INT 80h
