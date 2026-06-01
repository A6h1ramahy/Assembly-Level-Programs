/* PES2UG24CS023 */

        .data
@ Input numbers
A:      .word 3
B:      .word 4

        .text
        .global _start

_start:
        LDR R0, =A
        LDR R1, [R0]        @ R1 = A

        LDR R0, =B
        LDR R2, [R0]        @ R2 = B

        BL SUM_SQ           @ Call SUM_SQ procedure

        @ Final result is now in R0

stop:
        B stop              @ Infinite loop


@ ----------------------------------------
@ Procedure: SUM_SQ
@ Computes A^2 + B^2
@ Input : R1 = A, R2 = B
@ Output: R0 = A^2 + B^2
@ ----------------------------------------

SUM_SQ:
        STMFD SP!, {R1, R2, LR}

        MOV R0, R1          @ R0 = A
        BL SQUARE           @ Compute A^2
        MOV R3, R0          @ Store A^2 in R3

        MOV R0, R2          @ R0 = B
        BL SQUARE           @ Compute B^2

        ADD R0, R3, R0      @ R0 = A^2 + B^2

        LDMFD SP!, {R1, R2, PC}


@ ----------------------------------------
@ Procedure: SQUARE
@ Computes square of a number
@ Input : R0 = number
@ Output: R0 = square
@ ----------------------------------------

SQUARE:
        STMFD SP!, {LR}

        MOV R1, R0          @ Copy number (ARMv4 restriction fix)
        MUL R0, R1, R0      @ R0 = R1 * R0

        LDMFD SP!, {PC}
