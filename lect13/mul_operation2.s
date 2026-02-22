section .data

section .text
global _start

_start:
    MOV al, 0xff    ; Load AL with 255 (1111 1111 in binary)
    MOV bl, 2       ; Load BL with 2
    
    ; --- THE CALCULATION ---
    ; MUL bl performs: AX = AL * BL
    ; Calculation: 255 * 2 = 510
    ; 510 in Hexadecimal is 0x01FE.
    ; AH gets 0x01, AL gets 0xFE.
    MUL bl          ; EAX now contains 0x01FE (510)
    
    ; --- THE SYSCALL PITFALL ---
    ; When INT 80h is called, EAX = 510.
    ; On most Linux systems, there is no syscall 510.
    ; The kernel checks its table, finds no match, and returns 
    ; an error code (like -ENOSYS) into EAX.
    ;
    ; Because the program doesn't have a proper sys_exit (EAX=1),
    ; it continues to the next byte in memory, which is invalid code.
    
    INT 80h         ; Executes invalid syscall and then SEGFAULTS
