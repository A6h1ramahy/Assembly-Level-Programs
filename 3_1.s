/* PES2UG24CS023 */
/*
    R3 R2 R1 R0
+         R5 R4
-----------------
    R3 R2 R1 R0
*/

        .text
        .global _start

_start:
        @ 128-bit number
        MOV     R0, #0xFFFFFFFF    @ Least significant word
        MOV     R1, #0xFFFFFFFF
        MOV     R2, #0x00000001
        MOV     R3, #0x00000000    @ Most significant word

        @ 64-bit number
        MOV     R4, #0x00000001    @ Lower 32 bits
        MOV     R5, #0x00000000    @ Upper 32 bits

        @ Addition (reuse R3:R2:R1:R0)
        ADDS    R0, R0, R4         @ Add lower 32 bits
        ADC     R1, R1, R5         @ Add upper 32 bits
        ADC     R2, R2, #0         @ Propagate carry
        ADC     R3, R3, #0         @ Propagate carry

STOP:   B       STOP