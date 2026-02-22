section .data

section .text
global _start

_start:
    MOV eax, 11     ; Load EAX with 11 (The lower half of the dividend)
    MOV ecx, 2      ; Load ECX with 2 (The divisor)

    ; --- THE HIDDEN DANGER ---
    ; DIV ecx does: EAX = (EDX:EAX) / ECX
    ; It expects a 64-bit dividend split across EDX (high) and EAX (low).
    ; Since we didn't zero out EDX, it contains whatever garbage was 
    ; there before. If EDX is large, the result won't fit in EAX, 
    ; triggering a 'Floating point exception' (Division Error).
    
    DIV ecx         ; EAX = Quotient (5), EDX = Remainder (1)
    
    ; --- THE SYSCALL PITFALL ---
    ; Now EAX = 5. In Linux x86, syscall 5 is 'sys_open'.
    ; sys_open expects EBX to be a pointer to a filename string.
    ; EBX is currently undefined/garbage, so the kernel will fail.
    ; Without a sys_exit (EAX=1), the program will then SEGFAULT.

    INT 80h         ; Executes sys_open (incorrectly) and crashes
