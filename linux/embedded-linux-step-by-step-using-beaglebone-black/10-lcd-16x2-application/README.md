# Embedded Linux · 10 — Project: a 16x2 character LCD driven over GPIO

## What and why
Drive an HD44780 16x2 LCD in **4-bit mode** with 6 GPIOs (RS, E, D4–D7), RW tied to ground (write-only, so the 5 V LCD never drives the board's 3.3 V pins), and a 10 kΩ potentiometer on V0 for contrast. Implement the init sequence with its timing, `lcd_cmd`, `lcd_write_char`, cursor positioning, and a demo that shows the board's IP address and CPU temperature.

Do it twice: here in user space with libgpiod, and later through your own kernel driver in [ldd1 lab 06](../../linux-device-driver-programming-ldd1/README.md#labs).

## Labs (on the BeagleBone AI-64)
1. Write the init sequence from the HD44780 datasheet; explain each delay.
2. Show IP + temperature, updating once per second, as a systemd service.
3. Measure how long one screen update takes and where the time goes.

Put lab code in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
repo as an application (`./scripts/new-app.sh <name> --no-kernel` for
user-space labs) so it is cross-built and deployed with that repo's scripts.

## Remember forever
```
4-bit init: 0x33, 0x32, 0x28 (4-bit, 2 lines), 0x0C, 0x06, 0x01 (+ delays)
E pulse latches data on falling edge; RS=0 command, RS=1 data
line 2 starts at DDRAM 0x40 → cmd 0x80|0x40
RW to GND: never read the busy flag, use delays
```

**Reference:** HD44780 datasheet

---
[← Embedded Linux track](../README.md)
