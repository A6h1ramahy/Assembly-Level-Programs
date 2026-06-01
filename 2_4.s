        .data
A:      .byte   10
B:      .byte   20
C:      .byte   0

        .text
        .global _start

_start:
        LDR     R0, =A
        LDRB    R1, [R0]

        LDR     R0, =B
        LDRB    R2, [R0]

        ADD     R3, R1, R2

        LDR     R0, =C
        STRB    R3, [R0]

STOP:   B       STOP
