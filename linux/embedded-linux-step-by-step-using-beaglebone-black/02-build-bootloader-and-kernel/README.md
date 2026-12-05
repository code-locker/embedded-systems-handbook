# Embedded Linux · 02 — Build U-Boot and the kernel from source

## What and why
Building the boot chain yourself turns every file in lab 00 into something you own. The beaglebone-ai64 repo already has tested scripts; here you run them **and** understand each step: cross toolchain, defconfig, `menuconfig`, out-of-tree build directory, `Image`/`dtbs`/`modules`, `modules_install INSTALL_MOD_PATH=`, and installing on the board.

## Labs (on the BeagleBone AI-64)
1. `./scripts/build-uboot.sh` in beaglebone-ai64, then flash the three boot files to an SD card's boot partition and boot it.
2. Build the kernel standalone ([KERNEL-STANDALONE.md](https://github.com/code-locker/beaglebone-ai64/blob/develop/docs/build/KERNEL-STANDALONE.md)), enable a config option you can observe (e.g. a debugfs feature), deploy, and prove it is active.
3. Change `CONFIG_LOCALVERSION`, rebuild, and explain why your out-of-tree modules must now be rebuilt (vermagic).

Put lab code in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
repo as an application (`./scripts/new-app.sh <name> --no-kernel` for
user-space labs) so it is cross-built and deployed with that repo's scripts.

## Remember forever
```
ARCH=arm64 CROSS_COMPILE=aarch64-...- make O=build defconfig ; menuconfig ; Image dtbs modules
modules_install INSTALL_MOD_PATH=<rootfs> ; vermagic must match
U-Boot AI-64: r5 defconfig → tiboot3 ; a72 defconfig → tispl + u-boot.img
```

**Reference:** [docs/build/KERNEL.md](https://github.com/code-locker/beaglebone-ai64/blob/develop/docs/build/KERNEL.md), [KERNEL-STANDALONE.md](https://github.com/code-locker/beaglebone-ai64/blob/develop/docs/build/KERNEL-STANDALONE.md), [UBOOT-STANDALONE.md](https://github.com/code-locker/beaglebone-ai64/blob/develop/docs/build/UBOOT-STANDALONE.md)

---
[← Embedded Linux track](../README.md)
