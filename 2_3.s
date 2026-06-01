        .text
        .global _start

_start:
        MOV     R0, #48     @ Number 1
        MOV     R1, #18     @ Number 2

GCD:
        CMP     R0, R1
        SUBGT   R0, R0, R1
        SUBLT   R1, R1, R0
        BNE     GCD

        @ GCD is now in R0 (or R1)

STOP:   B       STOP
