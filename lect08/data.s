section .data
    num  DB 1 
    num2 DB 2 

section .text
global _start

_start:
    ; x86 general-purpose registers have a hierarchical structure.
    ; The base registers are: AX, BX, CX, DX (16-bit each).
    ; The 32-bit extension prefixes them with 'E' → EAX, EBX, ECX, EDX.
    ;
    ; Register slicing rules:
    ;  BX   = 16-bit register  (bits 0–15)
    ;  BL   = low  8 bits of BX  (bits 0–7)
    ;  BH   = high 8 bits of BX  (bits 8–15)
    ;
    ; BL and BH are not independent registers.
    ; They are *literal sub-components* of BX.
    ; Writing BL modifies only the lower byte of BX.
    ; Writing BH modifies only the upper byte of BX.
    ; Writing BX overwrites both BL and BH.
    ; Writing EBX overwrites BX entirely.
    ;
    ; This hierarchical aliasing is why using BL/BH affects later use of BX/EBX.
    ; Also BL/BH affects the result if accessing the value of BX/EBX.

    mov bl, [num]
    mov cl, [num2]
    mov eax, 1
    int 80h
