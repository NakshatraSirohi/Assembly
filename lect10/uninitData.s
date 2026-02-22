section .bss        ; Uninitialized data section (Block Started by Symbol)
    num RESB 3      ; Reserve 3 bytes of memory (no initial value)
                    ; RESB = "reserve bytes" — unlike DB = "define bytes",
                    ; it does NOT generate data, it only allocates/reserves space.

section .data
    num2 DB 3 DUP(2)     ; Allocate 3 bytes and initialize all of them to 2.
                         ; DUP(n) repeats the value n times, so expands to: DB 2,2,2

section .text
global _start

_start:
    ; In x86, writing directly like:
    ; mov [num], 1
    ; is ambiguous because the CPU does not know the intended size of the
    ; memory write (byte? word? dword?). Assembly requires explicit width.

    mov bl, 1          ; BL is an 8-bit register → size is now unambiguous
                       ; This gives the assembler enough information to
                       ; treat the memory access as one byte.

    mov [num], bl      ; Write 1 byte to num[0]
    mov [num+1], bl    ; Write 1 byte to num[1]
    mov [num+2], bl    ; Write 1 byte to num[2]
    ; At this point, the 3 reserved bytes contain: {1, 1, 1}

    mov cl, [num2]      ; Load the first byte of num2 (value 2) into CL.
                        ; num2 contains {2,2,2}, so [num2] refers to the
                        ; byte at offset 0 of this initialized 3-byte array.

    mov eax, 1          ; sys_exit
    int 80h

