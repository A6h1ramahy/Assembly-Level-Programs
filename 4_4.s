/* PES2UG24CS023 */
        .section .text
        .global _start

_start:
        LDR     R0, =A          @ Base address of Matrix A
        LDR     R1, =B          @ Base address of Matrix B
        LDR     R2, =C          @ Base address of Matrix C

        MOV     R3, #3          @ Number of rows
        MOV     R4, #0          @ Row index i = 0

ROW_LOOP:
        MOV     R5, #0          @ Column index j = 0
        MOV     R6, #3          @ Number of columns

COL_LOOP:
        @ Offset = (i * 3 + j) * 4
        MLA     R7, R4, R3, R5  @ R7 = (i * 3) + j
        MOV     R7, R7, LSL #2  @ R7 = R7 * 4 (word offset)

        LDR     R8, [R0, R7]    @ Load A[i][j]
        LDR     R9, [R1, R7]    @ Load B[i][j]
        ADD     R10, R8, R9     @ C[i][j] = A[i][j] + B[i][j]
        STR     R10, [R2, R7]   @ Store in Matrix C

        ADD     R5, R5, #1      @ j++
        CMP     R5, R6
        BLT     COL_LOOP

        ADD     R4, R4, #1      @ i++
        CMP     R4, R3
        BLT     ROW_LOOP

STOP:
        B       STOP            @ Infinite loop


        .section .data

A:
        .word   1, 2, 3
        .word   4, 5, 6
        .word   7, 8, 9

B:
        .word   9, 8, 7
        .word   6, 5, 4
        .word   3, 2, 1

C:
        .space  36              @ 9 × 4 bytes
