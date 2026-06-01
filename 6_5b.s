/* PES2UG24CS023 */

        .data
a:      .word 5
b:      .word 20
z:      .word 0

        .text
        .global _start

_start:
        LDR R0, =a
        LDR R1, [R0]        @ R1 = a

        LDR R0, =b
        LDR R2, [R0]        @ R2 = b

        MOV R3, R1, LSL #2  @ a << 2
        AND R4, R2, #15     @ b & 15
        ORR R5, R3, R4      @ z = (a<<2) | (b&15)

        LDR R0, =z
        STR R5, [R0]        @ store result

stop:
        B stop              @ infinite loop
