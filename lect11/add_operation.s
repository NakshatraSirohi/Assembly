section .data

section .text
global _start

_start:
    MOV al, 0b11111111  ; Load AL with 255 (max 8-bit value)
    MOV bl, 0b0001      ; Load BL with 1
    ADD al, bl          ; AL = 0, Carry Flag (CF) = 1 (result > 255)
    
    ADC ah, 0           ; AH = AH + 0 + CF (moves carry into high byte)
    ; At this point, AX = 00000001 00000000 (which is 256)

    INT 80h
