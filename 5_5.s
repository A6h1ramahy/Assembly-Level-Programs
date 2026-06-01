/* PES2UG24CS023 */

        .data
@ Array to be sorted
array:
        .word 5, 1, 4, 2, 3

@ Number of elements
N:
        .word 5

        .text
        .global _start

_start:
        LDR R0, =array      @ R0 = base address of array
        LDR R1, =N
        LDR R1, [R1]        @ R1 = N (number of elements)

        SUB R1, R1, #1      @ outer loop count = N - 1
        MOV R2, #0          @ i = 0

outer_loop:
        CMP R2, R1
        BEQ end_program

        MOV R3, #0          @ j = 0

inner_loop:
        SUB R4, R1, R2
        CMP R3, R4
        BEQ next_pass

        @ load array[j] and array[j+1]
        LDR R5, [R0, R3, LSL #2]
        LDR R6, [R0, R3, LSL #2 + 4]

        CMP R5, R6
        BLE no_swap         @ conditional instruction

        BL swap_elements

no_swap:
        ADD R3, R3, #1
        B inner_loop

next_pass:
        ADD R2, R2, #1
        B outer_loop

end_program:
        B end_program       @ infinite loop

@ ----------------------------------------
@ Subroutine: swap_elements
@ Swaps array[j] and array[j+1]
@ Uses stack to save registers
@ ----------------------------------------

swap_elements:
        STMFD SP!, {R5, R6, LR}

        STR R6, [R0, R3, LSL #2]
        STR R5, [R0, R3, LSL #2 + 4]

        LDMFD SP!, {R5, R6, PC}
