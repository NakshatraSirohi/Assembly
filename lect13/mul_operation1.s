section .data

section .text
global _start

_start:
    MOV al, 2           ; Load multiplicand into AL (8-bit accumulator)
    MOV bl, 3           ; Load multiplier into BL
    
    ; MUL bl performs: AX = AL * BL
    ; The result of an 8-bit MUL is always stored in the 16-bit AX register.
    ; This prevents overflow, as 255 * 255 (max 8-bit) fits into 16 bits.
    MUL bl              ; AX = 2 * 3 = 6
    
    ; --- SYSCALL PITFALL ---
    ; At this point, EAX contains 6.
    ; In Linux x86, syscall 6 is 'sys_close'.
    ; Since EBX is still 3, the kernel tries to close file descriptor 3.
    ; After the interrupt, the program will crash (Segfault) because
    ; there is no 'sys_exit' instruction following this line.
    
    INT 80h             ; Executes sys_close and then crashes
