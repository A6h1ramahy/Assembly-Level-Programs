/* PES2UG24CS023 */

        .data
@ AP parameters
A:      .word 2          @ first term
D:      .word 3          @ common difference
N:      .word 10         @ number of terms

@ Memory to store AP series
ap_array:
        .space 40        @ 10 words (10 * 4 bytes)

        .text
        .global _start

_start:
        LDR R0, =A
        LDR R1, [R0]        @ R1 = first term

        LDR R0, =D
        LDR R2, [R0]        @ R2 = common difference

        LDR R0, =N
        LDR R3, [R0]        @ R3 = number of terms

        LDR R4, =ap_array  @ R4 = base address of array

ap_loop:
        CMP R3, #0
        BEQ end_program

        STR R1, [R4]        @ store current term
        ADD R4, R4, #4

        ADD R1, R1, R2      @ next term = current + D
        SUB R3, R3, #1

        B ap_loop

end_program:
        B end_program       @ infinite loop
