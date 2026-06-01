/* PES2UG24CS023 */

        .text
        .global _start

_start:
        mov r0, #39          @ Start from rightmost column
        mov r1, #7           @ Row (middle)
        ldr r2, =message     @ Address of string

loop:
        swi 0x204            @ Display string
                             @ r0 = column
                             @ r1 = row
                             @ r2 = string address

        bl delay

        mov r0, r1           @ r0 = row
        swi 0x206            @ Clear that row

        subs r0, r0, #1      @ Decrement column
        bpl loop             @ If >= 0 continue

        mov r0, #39          @ Reset to rightmost
        b loop

delay:
        ldr r4, =150000      @ FIXED (instead of mov r4,#150000)

d1:     subs r4, r4, #1
        bne d1
        mov pc, lr

        .data
message:
        .asciz "HELLO WORLD"
