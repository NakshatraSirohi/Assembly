section .data
    num  DB 1   ; Define Byte (1 byte at address X)
    num2 DB 2   ; Define Byte (1 byte at address X+1)
                ; NOTE: In memory, these sit right next to each other: |01|02|...

section .text
global _start

_start:
    ; You moved a byte-sized pointer into a 4-byte (32-bit) register.
    ; Since 'num' is only 1 byte, the CPU blindly keeps reading the next 3 bytes to fill up EBX.
    ;
    ; Memory read: [num] (0x01) + [num2] (0x02) + [next 2 bytes (garbage/0)]
    ;
    ; Because x86 is Little Endian:
    ;   Byte 0 (0x01) goes to BL (lowest part)
    ;   Byte 1 (0x02) goes to BH (next part)
    ; Final EBX value: 0x00000201 (instead of just 0x1)
    mov ebx, [num]

    ; Reads 'num2' (0x02) plus whatever random garbage bytes exist 
    ; in memory after your data section to fill ECX.
    mov ecx, [num2]

    mov eax, 1 
    int 80h
