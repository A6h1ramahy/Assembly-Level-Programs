/* PES2UG24CS023 */
        .section .text
        .global _start

_start:
        LDR     R0, =X          @ Source address (X)
        LDR     R1, =Y          @ Destination address (Y)

        @ ---- First transfer: 6 words (24 bytes) ----
        LDMIA   R0!, {R2-R7}    @ Load 6 words from X
        STMIA   R1!, {R2-R7}    @ Store 6 words to Y

        @ ---- Second transfer: 6 words (24 bytes) ----
        LDMIA   R0!, {R2-R7}    @ Load next 6 words
        STMIA   R1!, {R2-R7}    @ Store next 6 words

        @ ---- Third transfer: remaining 4 words ----
        LDMIA   R0!, {R2-R5}    @ Load remaining 4 words
        STMIA   R1!, {R2-R5}    @ Store remaining 4 words

STOP:
        B       STOP            @ Infinite loop


        .section .data

X:
        .word   1, 2, 3, 4
        .word   5, 6, 7, 8
        .word   9, 10, 11, 12
        .word   13, 14, 15, 16

Y:
        .space  64              @ Space for 16 words (16 × 4 bytes)
