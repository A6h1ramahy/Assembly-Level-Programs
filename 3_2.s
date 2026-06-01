/* PES2UG24CS023 */
        .text
        .global _start

_start:
        MOV     R0, #5        @ Input number (n)
        MOV     R1, #1        @ Result = 1

FACTORIAL:
        CMP     R0, #1
        BLE     DONE

        MOV     R2, R1        @ Temp = result
        MOV     R3, R0        @ Counter = n

MULTIPLY:
        SUBS    R3, R3, #1
        BEQ     UPDATE
        ADD     R1, R1, R2
        B       MULTIPLY

UPDATE:
        SUB     R0, R0, #1
        B       FACTORIAL

DONE:
STOP:   B       STOP