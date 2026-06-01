/* PES2UG24CS023 */
        .section .text
        .global _start

_start:
        LDR     R0, =A          @ R0 = Base address of array A
        LDR     R1, =B          @ R1 = Base address of array B
        MOV     R2, #4          @ R2 = Number of elements (N = 4)
        MOV     R3, #0          @ R3 = Accumulator (Result = 0)

CONV_LOOP:
        LDR     R4, [R0], #4    @ Load element from A and increment pointer
        LDR     R5, [R1], #4    @ Load element from B and increment pointer
        MUL     R6, R4, R5      @ R6 = A[i] * B[i]
        ADD     R3, R3, R6      @ Accumulate result
        SUBS    R2, R2, #1      @ Decrement counter
        BNE     CONV_LOOP      @ Repeat until all elements processed

STOP:
        B       STOP            @ Infinite loop (end of program)

@ -----------------------------
@ DATA SECTION
@ -----------------------------
        .section .data

A:
        .word   1, 2, 3, 4      @ Input sequence A

B:
        .word   5, 6, 7, 8      @ Input sequence B
