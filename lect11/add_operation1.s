section .data

section .text
global _start

_start:
    MOV eax, 1      ; Intent: Set up for exit syscall? No, it's just a value here.
    MOV ebx, 2      ; Intent: Set up a status code?
    ADD eax, ebx    ; EAX now equals 3 (1 + 2 = 3)

    ; --- THE PROBLEM AREA ---
    ; When INT 80h is called, the kernel looks at EAX for the syscall number.
    ; EAX = 3 is the syscall for 'sys_read'.
    ; sys_read expects EBX to be a file descriptor, ECX a buffer, and EDX a size.
    ; Since those registers aren't set correctly, the kernel may return an error, 
    ; but more importantly, the program 'falls through' into invalid memory 
    ; because there is no proper 'sys_exit' (EAX = 1) to end the process.
    
    INT 80h         ; Executes sys_read (incorrectly) and then crashes/segfaults
