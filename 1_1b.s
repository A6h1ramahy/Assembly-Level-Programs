/*
   R3 R2 R1 R0
 + R7 R6 R5 R4
 ----------------
   R3 R2 R1 R0   (result reused)

*/


        .section .text
        .global _start

_start:
        /* Load first 128-bit number */
        MOV     R0, #1
        MOV     R1, #2
        MOV     R2, #3
        MOV     R3, #4

        /* Load second 128-bit number */
        MOV     R4, #5
        MOV     R5, #6
        MOV     R6, #7
        MOV     R7, #8

        /* 128-bit addition */
        ADDS    R0, R0, R4
        ADC     R1, R1, R5
        ADC     R2, R2, R6
        ADC     R3, R3, R7

end:
        B       end
