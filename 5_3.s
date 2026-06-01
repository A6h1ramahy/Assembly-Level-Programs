/* PES2UG24CS023 */

        .data
@ Number of Fibonacci terms
N:      .word 10

@ Memory to store Fibonacci sequence
fib_array:
        .space 40           @ 10 words (10 * 4 bytes)

        .text
        .global _start

_start:
        LDR R0, =N
        LDR R1, [R0]        @ R1 = N
        LDR R2, =fib_array  @ R2 = base address of array

        MOV R3, #0          @ fib(0) = 0
        MOV R4, #1          @ fib(1) = 1

        STR R3, [R2]        @ store fib(0)
        ADD R2, R2, #4
        STR R4, [R2]        @ store fib(1)
        ADD R2, R2, #4

        SUB R1, R1, #2      @ remaining terms = N - 2

fib_loop:
        CMP R1, #0
        BEQ end_program

        BL fib_next         @ compute next Fibonacci number

        STR R0, [R2]        @ store next Fibonacci number
        ADD R2, R2, #4

        SUB R1, R1, #1
        B fib_loop

end_program:
        B end_program       @ infinite loop (program end)

@ ------------------------------------------------
@ Subroutine: fib_next
@ Computes next Fibonacci number
@ Uses stack to preserve registers
@ Input : R3 = prev, R4 = curr
@ Output: R0 = next
@ ------------------------------------------------

fib_next:
        STMFD SP!, {R3, R4, LR}

        ADD R0, R3, R4      @ next = prev + curr
        MOV R3, R4          @ update prev
        MOV R4, R0          @ update curr

        LDMFD SP!, {R3, R4, PC}
