    .text
    .global _start

_start:
    MOV     R0, #10          @ Input number
    AND     R1, R0, #1
    CMP     R1, #0
    MOVEQ   R2, #0          @ Even
    MOVNE   R2, #1          @ Odd

stop:
    B       stop