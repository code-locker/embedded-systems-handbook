# Embedded Linux — boot chain, root filesystem and user-space hardware

The hands-on part of FastBit's **Embedded Linux Step by Step using BeagleBone
Black** (Udemy), redone on the **BeagleBone AI-64**. Host/PC setup lectures
are skipped (the beaglebone-ai64 repo's `workspace-setup` covers that); every
other topic is a lab here.

## Course coverage

Every item of the course's *What you'll learn* list, and where it is done here:

| Course topic (BeagleBone Black) | Lab (BeagleBone AI-64) |
|---|---|
| Understanding ROM – U-Boot – kernel boot process on Linux-ARM systems and testing | [00](00-boot-sequence/README.md) |
| Kernel and bootloader compilation step by step, and testing on the hardware | [02](02-build-bootloader-and-kernel/README.md) |
| U-Boot, MLO, SPL explanation and testing | [00](00-boot-sequence/README.md), [01](01-serial-console-and-u-boot/README.md) |
| Subsystems of the AM335x SoC: GPIOs, I2C, MMC, boot modes | [00](00-boot-sequence/README.md) (TDA4VM equivalents) |
| Platform devices and how they work | [03](03-device-tree-and-overlays/README.md); drivers side: [LDD1 L4](../linux-device-driver-programming-ldd1/README.md#l4--pcd_platform-platform-devices-and-a-platform-driver) |
| ARM board configuration files | [03](03-device-tree-and-overlays/README.md) |
| Linux device tree | [03](03-device-tree-and-overlays/README.md) |
| Boot modes of the AM335x | [00](00-boot-sequence/README.md) (boot modes section) |
| eMMC OS update and booting a new Debian OS | [05](05-emmc-flashing-and-os-update/README.md) |
| Serial booting (UART) | [00](00-boot-sequence/README.md): study only; the AI-64 exposes SD/eMMC boot |
| TFTP booting | [04](04-rootfs-busybox-and-nfs/README.md) |
| NFS booting | [04](04-rootfs-busybox-and-nfs/README.md) |
| BeagleBone networking | [04](04-rootfs-busybox-and-nfs/README.md) (networking section) |
| BusyBox compilation and testing | [04](04-rootfs-busybox-and-nfs/README.md) |
| Configuring and using Buildroot | [06](06-buildroot/README.md) |
| Writing uEnv.txt from scratch and testing | [01](01-serial-console-and-u-boot/README.md) (`extlinux.conf` + `boot.scr` from scratch) |
| Using I2C tools | [09](09-userspace-i2c-mpu6050-eeprom-spi-uart/README.md) |
| C application development with Eclipse IDE | [07](07-cross-development-and-remote-debugging/README.md) |
| GPIO programming | [08](08-userspace-leds-gpio-and-7-segment/README.md) |
| External LEDs and 7-segment displays | [08](08-userspace-leds-gpio-and-7-segment/README.md) |
| LCD interfacing and projects | [10](10-lcd-16x2-application/README.md) |
| MPU-6050 sensor and tilt sensing | [09](09-userspace-i2c-mpu6050-eeprom-spi-uart/README.md) |
| EEPROM programming | [09](09-userspace-i2c-mpu6050-eeprom-spi-uart/README.md) |

**Parts for the hardware labs:** USB-UART 3.3 V cable, micro SD card, LEDs +
resistors, a 7-segment display, an HD44780 16x2 LCD + 10 kΩ potentiometer, an
MPU-6050 module, an AT24C-series I2C EEPROM, breadboard and jumper wires.

## Labs, in order

| # | Lab |
|---|---|
| [00](00-boot-sequence/README.md) | The boot sequence: BeagleBone Black vs BeagleBone AI-64 |
| [01](01-serial-console-and-u-boot/README.md) | Serial console and the U-Boot shell |
| [02](02-build-bootloader-and-kernel/README.md) | Build U-Boot and the kernel from source |
| [03](03-device-tree-and-overlays/README.md) | Device tree, pinmux and overlays |
| [04](04-rootfs-busybox-and-nfs/README.md) | A root filesystem with BusyBox, booted over TFTP and NFS |
| [05](05-emmc-flashing-and-os-update/README.md) | eMMC: flash a new Debian image and boot from it |
| [06](06-buildroot/README.md) | Buildroot: a whole system image from one command |
| [07](07-cross-development-and-remote-debugging/README.md) | Cross development and remote debugging from an IDE |
| [08](08-userspace-leds-gpio-and-7-segment/README.md) | User space: LEDs, GPIO and a 7-segment display |
| [09](09-userspace-i2c-mpu6050-eeprom-spi-uart/README.md) | User space: I2C (MPU-6050, EEPROM), SPI and UART |
| [10](10-lcd-16x2-application/README.md) | Project: a 16x2 character LCD driven over GPIO |

## Where things live

- **This folder:** the lab guides (what to do, why, recall cards).
- **beaglebone-ai64 repo:** build scripts, boot docs, and your lab code as
  applications. This handbook never holds board binaries.

**Before this track:** DSA phases 1–2 and Linux internals part 0. Do it
**before** [linux-device-drivers](../device-drivers/README.md) and
[ldd1](../linux-device-driver-programming-ldd1/README.md): you need a board you can rebuild and boot.
