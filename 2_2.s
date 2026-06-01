        .text
        .global _start

_start:
        MOV     R0, #4                @ INPUT_VALUE
        MOV     R1, R0, LSL #6        @ 64 * R0
        ADD     R1, R1, R0, LSL #3    @ +8 * R0
        ADD     R1, R1, R0, LSL #1    @ +2 * R0
        ADD     R1, R1, R0            @ +1 * R0

STOP:   B       STOP