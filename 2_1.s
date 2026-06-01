        .text
        .global _start

_start:
        MOV     R0, #0          @ INPUT_VALUE
        CMP     R0, #0

        MOVEQ   R1, #1          @ R0 == 0
        MOVGT   R1, #2          @ R0 > 0
        MOVLT   R1, #3          @ R0 < 0

STOP:   B       STOP
