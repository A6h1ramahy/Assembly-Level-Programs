/* PES2UG24CS023 */

        .data
@ Input string (null terminated)
string:
        .asciz "ARM7TDMI"

        .text
        .global _start

_start:
        LDR R0, =string     @ R0 = pointer to string
        MOV R1, #0          @ R1 = length counter

strlen_loop:
        LDRB R2, [R0], #1   @ load character and increment pointer
        CMP R2, #0          @ check for null character
        BEQ end_program

        ADD R1, R1, #1      @ increment length
        B strlen_loop

end_program:
        MOV R0, R1          @ final length stored in R0

stop:
        B stop              @ infinite loop
