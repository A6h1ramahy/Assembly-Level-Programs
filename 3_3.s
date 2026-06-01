/* PES2UG24CS023 */
        .section .text
        .global _start

_start:
        LDR     R0, =SRC        @ R0 = Source address (Location A)
        LDR     R1, =DST        @ R1 = Destination address (Location B)
        MOV     R2, #8          @ 128 bytes / 16 bytes = 8 iterations

COPY_LOOP:
        LDMIA   R0!, {R3-R6}    @ Load 16 bytes from source
        STMIA   R1!, {R3-R6}    @ Store 16 bytes to destination
        SUBS    R2, R2, #1      @ Decrement counter
        BNE     COPY_LOOP      @ Repeat until R2 = 0

STOP:
        B       STOP            @ Infinite loop (program end)

@ -----------------------------
@ DATA SECTION
@ -----------------------------
        .section .data

SRC:
        @ 128 bytes source data (32 words)
        .word 0x11111111, 0x22222222, 0x33333333, 0x44444444
        .word 0x55555555, 0x66666666, 0x77777777, 0x88888888
        .word 0x99999999, 0xAAAAAAAA, 0xBBBBBBBB, 0xCCCCCCCC
        .word 0xDDDDDDDD, 0xEEEEEEEE, 0xFFFFFFFF, 0x12345678
        .word 0x87654321, 0xABCDEF01, 0x10FEDCBA, 0x0BADBEEF
        .word 0xDEADBEEF, 0xFACEB00C, 0xCAFEBABE, 0xFEEDFACE
        .word 0x13579BDF, 0x2468ACE0, 0x11223344, 0x55667788
        .word 0x99AABBCC, 0xDDEEFF00, 0xA5A5A5A5, 0x5A5A5A5A

DST:
        .space 128              @ Destination buffer (128 bytes)
