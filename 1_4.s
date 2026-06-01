    .text
    .global _start

_start:
    MOV     R0, #11
    MOV     R1, #10

    CMP     R0, R1
    BEQ     subtract

add:
    ADD     R2, R0, R1
    B       stop

subtract:
    SUB     R2, R0, R1

stop:
    B       stop
