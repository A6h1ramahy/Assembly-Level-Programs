/* PES2UG24CS023 */
        .section .text
        .global _start

_start:
        LDR     R0, =A          @ R0 = Base address of matrix A
        MOV     R1, #2          @ R1 = Row number (i = 2)
        MOV     R2, #3          @ R2 = Number of elements per row (C = 3)
        MOV     R3, #2          @ R3 = Column number (j = 2)

        MLA     R4, R1, R2, R3  @ R4 = (Row * Columns) + Column → Index

        MOV     R5, R4, LSL #2  @ R5 = Index * 4 (byte offset)
        ADD     R6, R0, R5      @ R6 = Address of A[2][2]

STOP:
        B       STOP            @ Infinite loop
        
        @ -----------------------------
        @ DATA SECTION
        @ -----------------------------
        
        .section .data
A:
        .word   1, 2, 3
        .word   4, 5, 6
        .word   7, 8, 9
