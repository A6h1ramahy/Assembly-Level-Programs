
/* PES2UG24CS023 */

        .data
@ Source matrix A (3x3)
A:
        .word 1, 2, 3
        .word 4, 5, 6
        .word 7, 8, 9

@ Destination matrix C (3x3)
C:
        .word 0, 0, 0
        .word 0, 0, 0
        .word 0, 0, 0

        .text
        .global _start

_start:
        LDR R1, =A          @ R1 = base address of source matrix
        LDR R2, =C          @ R2 = base address of destination matrix

        MOV R3, #0          @ i = row index

row_loop:
        CMP R3, #3
        BEQ end_program

        MOV R4, #0          @ j = column index

col_loop:
        CMP R4, #3
        BEQ next_row

        @ ---- get address of A[i][j] ----
        MOV R5, R1          @ base address A
        MOV R6, R3          @ i
        MOV R7, R4          @ j
        BL get_address
        LDR R8, [R0]        @ load element from A

        @ ---- get address of C[i][j] ----
        MOV R5, R2          @ base address C
        MOV R6, R3          @ i
        MOV R7, R4          @ j
        BL get_address
        STR R8, [R0]        @ store element into C

        ADD R4, R4, #1      @ j++
        B col_loop

next_row:
        ADD R3, R3, #1      @ i++
        B row_loop

end_program:
        B end_program       @ infinite loop (program end)

@ Subroutine to compute address of a[i][j]
@ Address = base + ((i * 3 + j) * 4)

get_address:
        STMFD SP!, {R5-R7, LR}

        MOV R9, #3          @ number of columns
        MLA R10, R6, R9, R7 @ R10 = (i * 3) + j
        MOV R10, R10, LSL #2 @ multiply by 4 (word size)
        ADD R0, R5, R10     @ R0 = effective address

        LDMFD SP!, {R5-R7, PC}
