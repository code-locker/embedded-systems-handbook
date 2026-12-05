# Embedded Linux · 01 — Serial console and the U-Boot shell

## What and why
Your most important embedded tool is the debug UART. Connect a 3.3 V USB-UART adapter to the AI-64's debug header (see the SRM), open it with `picocom -b 115200 /dev/ttyUSB0`, and interrupt autoboot.

U-Boot commands to master: `help`, `printenv`/`setenv`/`saveenv`, `bdinfo`, `mmc list`/`mmc dev`/`mmc part`, `ls mmc 1:1`, `load mmc ... ${loadaddr} Image`, `md`/`mw` (memory display/write), `i2c probe`, `gpio`, `booti ${kernel_addr_r} - ${fdt_addr_r}`, and `run` for scripts. The AI-64 Debian image boots from `extlinux.conf` (BBB images used `uEnv.txt`); read it and change `append` to add a kernel argument.

## Labs (on the BeagleBone AI-64)
1. Boot the kernel by hand from the U-Boot prompt: load Image and the DTB, set `bootargs`, `booti`.
2. Use `md` to read a GPIO register block (address from the TRM) and `mw` to toggle an LED before Linux starts.
3. Add `loglevel=8 initcall_debug` to the kernel command line and find the slowest initcall in `dmesg`.

Put lab code in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
repo as an application (`./scripts/new-app.sh <name> --no-kernel` for
user-space labs) so it is cross-built and deployed with that repo's scripts.

## Remember forever
```
picocom -b 115200 /dev/ttyUSB0 ; hit a key to stop autoboot
printenv / setenv / saveenv ; md / mw ; load ; booti (arm64) vs bootz (arm32)
bootargs = kernel command line ; extlinux.conf on AI-64, uEnv.txt on BBB
bootcmd = what autoboot runs
```

**Reference:** [docs/build/TFTP-BOOT.md](https://github.com/code-locker/beaglebone-ai64/blob/develop/docs/build/TFTP-BOOT.md) (U-Boot load addresses)

---
[← Embedded Linux track](../README.md)
