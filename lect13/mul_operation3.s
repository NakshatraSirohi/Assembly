section .data

section .text
global _start

_start:
    MOV al, 0xff    ; Load AL with 0xFF. IMUL sees this as -1.
    MOV bl, 2       ; Load BL with 2.
    
    ; --- THE CALCULATION ---
    ; IMUL bl performs: AX = AL * BL (Signed)
    ; Calculation: (-1) * 2 = -2.
    ; -2 in 16-bit Two's Complement is 0xFFFE.
    ; AH gets 0xFF, AL gets 0xFE.
    IMUL bl         ; EAX now contains 0xFFFE (65534 unsigned, -2 signed)
    
    ; --- THE SYSCALL PITFALL ---
    ; When INT 80h is called, EAX = 65534 (0x0000FFFE).
    ; Just like the previous example, 65534 is an invalid syscall number.
    ;
    ; The kernel returns an error (ENOSYS) to EAX. Because there is no 
    ; 'sys_exit' (EAX=1) following this line, the CPU attempts to 
    ; execute "garbage" memory immediately following the code.
    
    INT 80h         ; Executes invalid syscall and then SEGFAULTS
