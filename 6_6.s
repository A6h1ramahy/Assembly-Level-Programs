/* PES2UG24CS023 */

        .data
@ Input string
string:
        .asciz "ARM7TDMI"

@ Memory to store reversed string
rev_string:
        .space 20

        .text
        .global _start

_start:
        LDR R0, =string         @ R0 = address of input string
        LDR R1, =rev_string    @ R1 = address of reversed string

        BL STRING_PROC         @ call main string procedure

stop:
        B stop                 @ infinite loop

@ ------------------------------------------
@ Procedure: STRING_PROC
@ Calls LENGTH and REVERSE
@ ------------------------------------------
STRING_PROC:
        STMFD SP!, {R0, R1, LR}

        MOV R2, R0             @ save string address
        BL LENGTH              @ find length of string
        MOV R3, R0             @ R3 = length

        MOV R0, R2             @ restore string address
        BL REVERSE             @ reverse string

        LDMFD SP!, {R0, R1, PC}

@ ------------------------------------------
@ Procedure: LENGTH
@ Finds length of string
@ Input : R0 = string address
@ Output: R0 = length
@ ------------------------------------------
LENGTH:
        STMFD SP!, {R1, LR}

        MOV R1, #0             @ length counter

len_loop:
        LDRB R2, [R0, R1]
        CMP R2, #0
        BEQ len_done
        ADD R1, R1, #1
        B len_loop

len_done:
        MOV R0, R1             @ return length in R0

        LDMFD SP!, {R1, PC}

@ ------------------------------------------
@ Procedure: REVERSE
@ Reverses string into separate memory
@ Input :
@   R0 = source string address
@   R1 = destination string address
@   R3 = length of string
@ ------------------------------------------
REVERSE:
        STMFD SP!, {R0-R4, LR}

        SUB R3, R3, #1         @ last index = length - 1
        MOV R4, #0             @ index for destination

rev_loop:
        CMP R3, #0
        BLT rev_done

        LDRB R2, [R0, R3]      @ load from end of source
        STRB R2, [R1, R4]      @ store to destination

        SUB R3, R3, #1
        ADD R4, R4, #1
        B rev_loop

rev_done:
        MOV R2, #0
        STRB R2, [R1, R4]      @ null terminate reversed string

        LDMFD SP!, {R0-R4, PC}
