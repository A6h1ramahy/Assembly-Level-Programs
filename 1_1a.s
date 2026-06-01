/*PES2UG24CS023*/
/*
Number 1 : R1 R0
Number 2 : R3 R2
Result   : R1 R0   (reused)
*/


        .section .text
        .global _start

_start:
        /* Load 64-bit number 1 */
        MOV     R0, #1      @ Lower 32 bits
        MOV     R1, #2      @ Upper 32 bits

        /* Load 64-bit number 2 */
        MOV     R2, #3
        MOV     R3, #4

        /* 64-bit addition */
        ADDS    R0, R0, R2           @ Add LSB
        ADC     R1, R1, R3           @ Add MSB with carry

end:
        B       end