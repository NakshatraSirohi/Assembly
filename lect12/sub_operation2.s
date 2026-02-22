section .data

section .text
global _start

_start:
    MOV eax, 3      ; Load 3 into EAX
    MOV ebx, 5      ; Load 5 into EBX
    SUB eax, ebx    ; EAX = 3 - 5 = -2 (represented as 0xFFFFFFFE)

    ; --- THE "NEGATIVE SYSCALL" PITFALL ---
    ; In Assembly, a negative result triggers the Sign Flag (SF).
    ; EAX now contains 0xFFFFFFFE (4,294,967,294 in decimal).
    ;
    ; Problem 1: There is no syscall 4.2 billion. 
    ; Problem 2: When INT 80h is called, the Linux kernel looks at EAX.
    ; Since 0xFFFFFFFE is not a valid syscall number, the kernel returns 
    ; an error (usually -ENOSYS) into EAX and tries to return to the 
    ; next instruction.
    ;
    ; Problem 3: Because there is no code after INT 80h, the processor 
    ; "falls off the cliff" into unmapped memory.
    
    INT 80h         ; Fails to find a syscall, returns error, then SEGFAULTS
