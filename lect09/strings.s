section .data
    string1 DB "ABC", 0
    string2 DB "DEF", 0

section .text
global _start

_start:
    mov bl, [string1]
    mov eax, 1
    int 80h
