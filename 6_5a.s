/* PES2UG24CS023 */

        .data
@ Input string (null terminated)
string:
        .asciz "ARM7TDMI"

        .text
        .global _start

_start:
        LDR R0, =string     @ R0 = base address of string
        MOV R1, #0          @ R1 = length counter

@ -----------------------------
@ Find length of string
@ -----------------------------
len_loop:
        LDRB R2, [R0, R1]
        CMP R2, #0
        BEQ len_done
        ADD R1, R1, #1
        B len_loop

len_done:
        CMP R1, #1          @ if length <= 1, no swap needed
        BLE end_program

@ -----------------------------
@ Swap first and last characters
@ -----------------------------
        LDR R0, =string

        LDRB R3, [R0]       @ R3 = first character
        SUB R1, R1, #1      @ last index = length - 1
        LDRB R4, [R0, R1]   @ R4 = last character

        STRB R4, [R0]       @ store last char at first position
        STRB R3, [R0, R1]   @ store first char at last position

end_program:
        B end_program       @ infinite loop
