/* PES2UG24CS023 */

        .text
        .global _start

_start:
        mov r0, #1          @ Start with right LED

loop:
        swi 0x201           @ LED control
                            @ r0=1 → Right LED
                            @ r0=2 → Left LED
                            @ r0=3 → Both LEDs

        bl delay

        add r0, r0, #1
        cmp r0, #3
        ble loop

        mov r0, #1
        b loop

delay:
        mov r4, #128000
d1:     subs r4, r4, #1
        bne d1
        mov pc, lr
