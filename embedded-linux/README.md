# Embedded Linux — boot chain, root filesystem and user-space hardware

The hands-on part of FastBit's **Embedded Linux Step by Step using BeagleBone
Black** (Udemy), redone on the **BeagleBone AI-64**. Host/PC setup lectures
are skipped (the beaglebone-ai64 repo's `workspace-setup` covers that); every
other topic is a lab here.

> The section-to-lab mapping below was written from the course's published
> outline. Compare it with your course's section list and open an issue (or
> tell Claude) if a section is missing.

| Course topic (BeagleBone Black) | Lab here (BeagleBone AI-64) |
|---|---|
| Boot sequence, ROM code, SPL/MLO, U-Boot, boot modes | [00](00-boot-sequence/README.md) |
| Serial debug, U-Boot commands, uEnv.txt, bootargs | [01](01-serial-console-and-u-boot/README.md) |
| Cross toolchain, building U-Boot and the kernel | [02](02-build-bootloader-and-kernel/README.md) |
| Device tree, pin configuration | [03](03-device-tree-and-overlays/README.md) |
| BusyBox root filesystem, TFTP + NFS boot | [04](04-rootfs-busybox-and-nfs/README.md) |
| LED and GPIO control from user space | [05](05-userspace-leds-and-gpio/README.md) |
| Sensors over I2C/SPI, UART | [06](06-userspace-i2c-spi-uart/README.md) |
| 16x2 LCD application | [07](07-lcd-16x2-application/README.md) |

## Labs

| # | Lab |
|---|---|
| [00](00-boot-sequence/README.md) | The boot sequence: BeagleBone Black vs BeagleBone AI-64 |
| [01](01-serial-console-and-u-boot/README.md) | Serial console and the U-Boot shell |
| [02](02-build-bootloader-and-kernel/README.md) | Build U-Boot and the kernel from source |
| [03](03-device-tree-and-overlays/README.md) | Device tree, pinmux and overlays |
| [04](04-rootfs-busybox-and-nfs/README.md) | A root filesystem with BusyBox, booted over TFTP and NFS |
| [05](05-userspace-leds-and-gpio/README.md) | User space: LEDs and GPIO |
| [06](06-userspace-i2c-spi-uart/README.md) | User space: I2C, SPI and UART |
| [07](07-lcd-16x2-application/README.md) | Project: a 16x2 character LCD driven over GPIO |

## Where things live

- **This folder:** the lab guides (what to do, why, recall cards).
- **beaglebone-ai64 repo:** build scripts, boot docs, and your lab code as
  applications. This handbook never holds board binaries.

**Before this track:** DSA phases 1–2 and Linux internals part 0. Do it
**before** [linux-device-drivers](../linux-device-drivers/README.md) and
[ldd1](../ldd1/README.md): you need a board you can rebuild and boot.
