# Embedded Linux · 06 — User space: I2C, SPI and UART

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

## Remember forever
```
I2C: open(/dev/i2c-N); ioctl(I2C_SLAVE, addr) or I2C_RDWR with i2c_msg[]
SPI: /dev/spidevB.C; ioctl(SPI_IOC_MESSAGE(n), spi_ioc_transfer[])
UART: termios cfmakeraw, cfsetspeed, VMIN/VTIME or poll()
user space first, kernel driver when you need IRQs, timing or a standard interface
```

**Reference:** [linux-device-drivers 07](../../linux-device-drivers/07-gpio-i2c-spi-drivers/README.md) (the kernel-side versions)

---
[← Embedded Linux track](../README.md)
