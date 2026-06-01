/* PES2UG24CS023 */

        .data
@ Input strings
str1:
        .asciz "ARM7 "
str2:
        .asciz "TDMI"

@ Destination string
result:
        .space 50

        .text
        .global _start

_start:
        LDR R0, =str1       @ R0 = pointer to string1
        LDR R1, =str2       @ R1 = pointer to string2
        LDR R2, =result     @ R2 = pointer to result string

@ Copy string1 to result
copy_str1:
        LDRB R3, [R0], #1
        CMP R3, #0
        BEQ copy_str2
        STRB R3, [R2], #1
        B copy_str1

@ Copy string2 to result
copy_str2:
        LDRB R3, [R1], #1
        CMP R3, #0
        BEQ finish
        STRB R3, [R2], #1
        B copy_str2

finish:
        MOV R3, #0
        STRB R3, [R2]       @ null terminate result string

@ -----------------------------
@ Display the concatenated string
@ Using ARM semihosting
@ -----------------------------
        LDR R0, =result     @ address of string
        BL print_string

stop:
        B stop              @ infinite loop

@ --------------------------------
@ Subroutine: print_string
@ Prints a null-terminated string
@ --------------------------------
print_string:
        STMFD SP!, {LR}

        MOV R1, R0          @ string address
        MOV R0, #4          @ SYS_WRITE0
        SWI 0x123456        @ semihosting call

        LDMFD SP!, {PC}
