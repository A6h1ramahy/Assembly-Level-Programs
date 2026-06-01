/* PES2UG24CS023 */
        .section .text
        .global _start

_start:
        MOV     R0, #25         @ Load number (example: 25)
        MOV     R1, #0          @ Load 0
        RSB     R2, R0, R1      @ R2 = 0 - R0 → 2's complement

STOP:
        B       STOP            @ Infinite loop
