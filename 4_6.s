/* PES2UG24CS023 */
        .section .text
        .global _start

_start:
        LDR     R0, =A          @ R0 → address of array A
        LDR     R1, =B          @ R1 → address of array B
        MOV     R2, #5          @ Number of elements (N)
        MOV     R3, #0          @ Accumulator = 0

LOOP:
        LDR     R4, [R0], #4    @ Load A[i], increment pointer
        LDR     R5, [R1], #4    @ Load B[i], increment pointer
        MUL     R6, R4, R5      @ R6 = A[i] × B[i]
        ADD     R3, R3, R6      @ Accumulate sum
        SUBS    R2, R2, #1      @ Decrement count
        BNE     LOOP            @ Repeat till N = 0

        LDR     R7, =RESULT
        STR     R3, [R7]        @ Store convolution result

STOP:
        B       STOP            @ Infinite loop


        .section .data

A:
        .word   1, 2, 3, 4, 5   @ Array A
B:
        .word   5, 4, 3, 2, 1   @ Array B
RESULT:
        .word   0              @ Result storage
