        .data
NUMS:   .word 1,2,3,4,5,6,7,8
COUNT:  .word 8
SUM:    .word 0

        .text
        .global _start

_start:
        LDR     R0, =NUMS
        LDR     R1, =COUNT
        LDR     R1, [R1]
        MOV     R2, #0          @ Sum

LOOP:
        LDR     R3, [R0], #4
        AND     R4, R3, #1
        CMP     R4, #0
        ADDEQ   R2, R2, R3
        SUBS    R1, R1, #1
        BNE     LOOP

        LDR     R0, =SUM
        STR     R2, [R0]

STOP:   B       STOP