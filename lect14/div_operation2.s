section .data

section .text
global _start

_start:
    MOV eax, 0xff   ; Load EAX with 255. 
                    ; Note: Because EAX is 32-bit, 0xFF is positive 255.
                    ; To represent -1 in EAX, it would need to be 0xFFFFFFFF.
    
    MOV ecx, 2      ; Load divisor into ECX

    ; --- THE DANGER ZONE ---
    ; IDIV ecx performs: (EDX:EAX) / ECX
    ;
    ; If EDX is not prepared, the CPU sees a massive 64-bit number.
    ; Even worse: IDIV is sensitive to the SIGN of the 64-bit number.
    ; If EDX is 0, the CPU treats (EDX:EAX) as positive 255.
    ; If EDX is 0xFFFFFFFF, it treats it as a negative 64-bit number.
    
    IDIV ecx        ; EAX = Quotient (127), EDX = Remainder (1)

    ; --- THE SYSCALL PITFALL ---
    ; EAX now contains 127. 
    ; In Linux x86, syscall 127 is 'sys_create_module' (usually disabled or restricted).
    ; The kernel will likely return an error (EPERM or ENOSYS).
    ; As always, without a sys_exit (EAX=1), the program will then SEGFAULT.

    INT 80h         ; Executes invalid/restricted syscall and crashes
