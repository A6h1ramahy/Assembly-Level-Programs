/* PES2UG24CS023 */

        .data
@ 3x3 matrix stored in row-major order
matrix:
        .word 1, 2, 3
        .word 4, 5, 6
        .word 7, 8, 9

        .text
        .global _start

_start:
        LDR R1, =matrix     @ R1 = base address of matrix
        MOV R2, #0          @ i = row index
        MOV R8, #0          @ sum = 0

row_loop:
        CMP R2, #3
        BEQ end_program

        MOV R3, #0          @ j = column index

col_loop:
        CMP R3, #3
        BEQ next_row

        @ call subroutine to get address of matrix[i][j]
        MOV R4, R1          @ base address
        MOV R5, R2          @ i
        MOV R6, R3          @ j
        BL get_address

        LDR R7, [R0]        @ load matrix element
        ADD R8, R8, R7      @ accumulate sum

        ADD R3, R3, #1      @ j++
        B col_loop

next_row:
        ADD R2, R2, #1      @ i++
        B row_loop

end_program:
        MOV R0, R8          @ final sum in R0

stop:
        B stop              @ infinite loop (program end)

@ Subroutine to compute address of matrix[i][j]
@ Address = base + ((i * 3 + j) * 4)

get_address:
        STMFD SP!, {R4-R7, LR}

        MOV R7, #3          @ number of columns
        MLA R6, R5, R7, R6  @ R6 = (i * 3) + j
        MOV R6, R6, LSL #2  @ multiply by 4 (word size)
        ADD R0, R4, R6      @ R0 = effective address

        LDMFD SP!, {R4-R7, PC}
