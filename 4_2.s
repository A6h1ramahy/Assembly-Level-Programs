/* PES2UG24CS023 */
        .section .text
        .global _start

_start:
        LDR     R0, =MATRIX     @ Base address of matrix
        MOV     R1, #3          @ Order of matrix (N = 3)
        MOV     R2, #0          @ Row index i = 0

ROW_LOOP:
        MOV     R3, #0          @ Column index j = 0

COL_LOOP:
        CMP     R2, R3          @ Compare row and column index
        MOVEQ   R4, #2          @ If i == j → diagonal element = 2
        MOVNE   R4, #0          @ Else → 0

        STR     R4, [R0], #4    @ Store element and increment address
        ADD     R3, R3, #1      @ j++
        CMP     R3, R1
        BLT     COL_LOOP

        ADD     R2, R2, #1      @ i++
        CMP     R2, R1
        BLT     ROW_LOOP

STOP:
        B       STOP            @ Infinite loop


        .section .data

MATRIX:
        .word   0, 0, 0
        .word   0, 0, 0
        .word   0, 0, 0
