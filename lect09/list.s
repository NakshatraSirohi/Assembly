section .data
    ; A raw byte array. Assembly has no built-in concept of “lists” or
    ; automatic termination, so the program must define an explicit end marker.
    ;
    ; Here the value -1 (0xFF) acts as a sentinel. During iteration, the loop
    ; stops when this sentinel is encountered. This prevents reading past the
    ; intended bounds of the array.
    ;
    ; Example byte sequence:
    ;   1, 2, 3, 4  → valid elements
    ;  -1           → sentinel marking the end
    ;
    ; Sentinal can be anything which is not expected in the list eg. {INT_MIN, INT_MAX, 0, -1}
    ; Using a sentinel is necessary because intel_x86 assembly does not track array
    ; lengths or end, so the programmer must define the stopping condition explicitly.
    list DB 1, 2, 3, 4, -1

section .text
global _start

_start:
    mov bl, [list]
    mov eax, 1
    int 80h
