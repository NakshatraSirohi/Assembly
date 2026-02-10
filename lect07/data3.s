section .data
    num dw 5              ; define a 16-bit (word) value

section .text
    global _start

_start:
    mov eax, 1            
    movzx ebx, word [num] 
    ; load 16-bit num, zero-extend to 32-bit EBX: ????0005 -> 00000005
    ; 'ebx' is a 32 bit register and 'mov' loads 32 bits into it by default
    ; otherwise it will load garbage value in rest of the 16 bits
    
    int 0x80              

