section .data

section .text
global _start

_start:
    MOV eax, 5      ; Load 5 into EAX
    MOV ebx, 3      ; Load 3 into EBX
    SUB eax, ebx    ; EAX = EAX - EBX (Result is 2)

    ; --- THE "FORK" PITFALL ---
    ; By the time we reach INT 80h, EAX contains 2.
    ; In Linux x86, syscall 2 is 'sys_fork' (create a child process).
    ;
    ; Problem 1: You aren't trying to fork; you're trying to do math.
    ; Problem 2: After a fork, the CPU returns to the next instruction.
    ; Since there is no instruction after INT 80h, the Instruction Pointer 
    ; (EIP) continues into unmapped memory, causing a Segmentation Fault.
    
    INT 80h         ; Executes 'sys_fork' and then crashes
