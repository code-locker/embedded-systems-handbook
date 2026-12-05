# Embedded Linux · 08 — User space: LEDs, GPIO and a 7-segment display

## What and why
Most hardware can be driven without writing a driver. LEDs: `/sys/class/leds/<name>/{brightness,trigger}` (try the `heartbeat` and `timer` triggers). GPIO: the old `/sys/class/gpio` interface is **deprecated**; use the GPIO character device through **libgpiod** (`gpiodetect`, `gpioinfo`, `gpioset`, `gpioget`, `gpiomon`) and its C API.

## Labs (on the BeagleBone AI-64)
1. Write a C program that blinks a user LED through sysfs with error handling and restores the trigger on exit (SIGINT handler: [linux-internals 13](../../linux-internals/13-signals-eventfd-and-epoll/README.md)).
2. Wire an LED and a button to header pins (3.3 V only, with resistors); with libgpiod in C, toggle the LED on each button press using edge events, not polling.
3. Measure GPIO toggle rate from user space with `gpioset` vs your C program vs a kernel module (compare later with [linux-device-drivers 07](../../linux-device-drivers/07-gpio-i2c-spi-drivers/README.md)).

Put lab code in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
repo as an application (`./scripts/new-app.sh <name> --no-kernel` for
user-space labs) so it is cross-built and deployed with that repo's scripts.

4. **7-segment display.** Drive a common-cathode (or common-anode) display: 7 segment GPIOs through resistors, a segment lookup table (`0x3F` = "0" for segments a–g), and a counter from 0 to 9. For two digits, multiplex: drive the digit-select pins with transistors and switch digits fast enough (≥ 100 Hz per digit) that both look lit. Measure the flicker on a loaded system and explain it with [linux-internals 15](../../linux-internals/15-scheduling-and-real-time/README.md).

## Remember forever
```
LEDs: /sys/class/leds/X/brightness, trigger (none|heartbeat|timer)
GPIO: /dev/gpiochipN via libgpiod; /sys/class/gpio is deprecated
gpioinfo / gpioset chip line=1 / gpiomon (edge events)
AI-64 header I/O is 3.3 V and not 5 V tolerant
7-seg: one GPIO per segment + lookup table; multiplex digits ≥ 100 Hz each
```

**Reference:** P8/P9 pinout PDF in beaglebone-ai64 `docs/upstream/TDA4VM-TRM/GPIO/`

---
[← Embedded Linux track](../README.md)
