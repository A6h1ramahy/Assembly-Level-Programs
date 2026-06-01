/* PES2UG24CS023 */

        .text
        .global _start

_start:
again:
        swi 0x202           @ Check black buttons
                            @ r0=1 → Right button
                            @ r0=2 → Left button

        cmp r0, #1
        beq forward

        cmp r0, #2
        beq reverse

        b again

@ -------- Forward 0 → F --------
forward:
        mov r5, #16
        ldr r1, =digits

f_loop:
        ldrb r0, [r1], #1
        swi 0x200           @ Display on 8-segment
        bl delay
        subs r5, r5, #1
        bne f_loop
        b again

@ -------- Reverse F → 0 --------
reverse:
        mov r5, #16
        ldr r1, =digits
        add r1, r1, #15

r_loop:
        ldrb r0, [r1], #-1
        swi 0x200
        bl delay
        subs r5, r5, #1
        bne r_loop
        b again

delay:
        mov r4, #64000
d2:     subs r4, r4, #1
        bne d2
        mov pc, lr

        .data
digits:
        .byte 0b11101101   @ 0
        .byte 0b01100000   @ 1
        .byte 0b01101110   @ 2
        .byte 0b11111010   @ 3
        .byte 0b00110011   @ 4
        .byte 0b10101011   @ 5
        .byte 0b10101111   @ 6
        .byte 0b01110000   @ 7
        .byte 0b11101111   @ 8
        .byte 0b11100011   @ 9
        .byte 0b11100111   @ A
        .byte 0b00101111   @ B
        .byte 0b10001101   @ C
        .byte 0b01101110   @ D
        .byte 0b10001111   @ E
        .byte 0b10000111   @ F
