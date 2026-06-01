/* PES2UG24CS023 */

        .data
@ Input string (null terminated)
string:
        .asciz "ARM assembly language is fun"

        .text
        .global _start

_start:
        LDR R0, =string     @ R0 = pointer to string
        MOV R1, #0          @ R1 = word count
        MOV R2, #0          @ R2 = in_word flag (0 = no, 1 = yes)

count_loop:
        LDRB R3, [R0], #1   @ load character and increment pointer
        CMP R3, #0          @ check for end of string
        BEQ end_program

        CMP R3, #' '        @ check if space
        BEQ space_found

        @ non-space character
        CMP R2, #0
        BNE count_loop

        ADD R1, R1, #1      @ new word found
        MOV R2, #1          @ set in_word flag
        B count_loop

space_found:
        MOV R2, #0          @ reset in_word flag
        B count_loop

end_program:
        MOV R0, R1          @ final word count in R0

stop:
        B stop              @ infinite loop
