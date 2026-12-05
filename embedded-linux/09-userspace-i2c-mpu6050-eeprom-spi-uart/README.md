# Embedded Linux · 09 — User space: I2C (MPU-6050, EEPROM), SPI and UART

## What and why
Talk to real peripherals from user space before writing kernel drivers for them:

- **I2C** with `i2c-tools` (`i2cdetect`, `i2cget`, `i2cset`) and from C with `/dev/i2c-N` and `ioctl(I2C_RDWR)`. Device: an MPU-6050 IMU (address 0x68) or any I2C sensor.
- **SPI** with `/dev/spidevX.Y` and `ioctl(SPI_IOC_MESSAGE)` (enable spidev in an overlay, lab 03).
- **UART** with `termios` in raw mode (115200 8N1), `poll()` for reads with a timeout.

## Labs (on the BeagleBone AI-64)
1. Read the MPU-6050 `WHO_AM_I` register, then stream accelerometer and gyro at 100 Hz from C. This feeds [ROS 2 lesson 05](../../robotics/ros2/05-custom-interfaces/README.md).
2. Loop back a UART (TX→RX) and write a test that sends 1 MB and checks every byte.
3. Read a SPI device ID; capture the transaction with a logic analyser if you have one.

Put lab code in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
repo as an application (`./scripts/new-app.sh <name> --no-kernel` for
user-space labs) so it is cross-built and deployed with that repo's scripts.

4. **Tilt sensing with the MPU-6050.** Wake it (write 0 to `PWR_MGMT_1`, 0x6B), read the 14-byte block from `ACCEL_XOUT_H` (0x3B), convert with the full-scale setting, and compute pitch and roll: `pitch = atan2(-ax, sqrt(ay² + az²))`, `roll = atan2(ay, az)`. Add a complementary filter with the gyro and compare noise. (This is the same projected-gravity idea as [microduck exercise 01](../../robotics/microduck/learning/exercises/ex01_gravity.py).)
5. **EEPROM programming.** With an AT24C-series I2C EEPROM: write and read back bytes, then a full page, then data that crosses a page boundary, and show why it wraps. Poll for write completion (the chip NACKs while it writes). Then let the kernel's `at24` driver handle it (an overlay node) and use `/sys/bus/i2c/devices/*/eeprom` instead. The kernel-side version is in [linux-device-drivers 07](../../linux-device-drivers/07-gpio-i2c-spi-drivers/README.md) (`esh_eeprom.c`).

## Remember forever
```
I2C: open(/dev/i2c-N); ioctl(I2C_SLAVE, addr) or I2C_RDWR with i2c_msg[]
SPI: /dev/spidevB.C; ioctl(SPI_IOC_MESSAGE(n), spi_ioc_transfer[])
UART: termios cfmakeraw, cfsetspeed, VMIN/VTIME or poll()
user space first, kernel driver when you need IRQs, timing or a standard interface
MPU-6050: 0x68, wake via 0x6B=0, data at 0x3B (14 bytes, big-endian)
EEPROM: page writes wrap at the page boundary; poll ACK until the write finishes
```

**Reference:** [linux-device-drivers 07](../../linux-device-drivers/07-gpio-i2c-spi-drivers/README.md) (the kernel-side versions)

---
[← Embedded Linux track](../README.md)
