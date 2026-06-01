/* PES2UG24CS023 */
        .section .text
        .global _start

_start:
        LDR     R0, =NUM        @ Load address of 32-bit number
        LDR     R1, [R0]        @ R1 = number
        MOV     R2, #32         @ Bit counter (32 bits)
        MOV     R3, #0          @ Count of 1s = 0

COUNT_LOOP:
        AND     R4, R1, #1      @ Check LSB
        ADD     R3, R3, R4      @ Increment count if bit = 1
        MOV     R1, R1, LSR #1  @ Shift right by 1 (FIXED)
        SUBS    R2, R2, #1      @ Decrement bit count
        BNE     COUNT_LOOP

        AND     R7, R3, #1      @ R7 = 0 (even), 1 (odd)

STOP:
        B       STOP            @ Infinite loop


        .section .data

NUM:
        .word   0x0000000F      @ Example: 4 ones → EVEN parity
