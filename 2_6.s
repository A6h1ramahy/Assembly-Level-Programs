        .data
A:      .word 5
B:      .word 3
C:      .word 0

        .text
        .global _start

_start:
        LDR     R0, =A
        LDR     R1, [R0]

        LDR     R0, =B
        LDR     R2, [R0]

        ADD     R3, R1, R2          @ A + B
        MOV     R4, R2, LSL #3      @ 8B
        ADD     R4, R4, R2, LSL #2  @ +4B
        ADD     R4, R4, R2          @ +B = 13B

        ADD     R5, R3, R4          @ Final result

        LDR     R0, =C
        STR     R5, [R0]

STOP:   B       STOP
