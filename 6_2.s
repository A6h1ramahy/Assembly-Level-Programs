/* PES2UG24CS023 */

        .data
A:
        .word 1, 2
        .word 3, 4

B:
        .word 5, 6
        .word 7, 8

C:
        .word 0, 0
        .word 0, 0

        .text
        .global _start

_start:
        LDR R0, =A
        LDR R1, =B
        LDR R2, =C

        MOV R3, #0          @ i

row_loop:
        CMP R3, #2
        BEQ end_program

        MOV R4, #0          @ j

col_loop:
        CMP R4, #2
        BEQ next_row

        MOV R5, #0          @ k
        MOV R6, #0          @ sum

mul_loop:
        CMP R5, #2
        BEQ store_result

        @ A[i][k]
        MOV R7, R3
        MOV R7, R7, LSL #1      @ i*2
        ADD R7, R7, R5
        MOV R7, R7, LSL #2      @ *4 (word size)
        LDR R8, [R0, R7]

        @ B[k][j]
        MOV R9, R5
        MOV R9, R9, LSL #1      @ k*2
        ADD R9, R9, R4
        MOV R9, R9, LSL #2      @ *4
        LDR R10, [R1, R9]

        @ Multiply accumulate
        MUL R11, R8, R10
        ADD R6, R6, R11

        ADD R5, R5, #1
        B mul_loop

store_result:
        @ C[i][j]
        MOV R7, R3
        MOV R7, R7, LSL #1
        ADD R7, R7, R4
        MOV R7, R7, LSL #2
        STR R6, [R2, R7]

        ADD R4, R4, #1
        B col_loop

next_row:
        ADD R3, R3, #1
        B row_loop

end_program:
        B end_program
