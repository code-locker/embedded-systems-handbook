# LDD1 — FastBit "Linux Device Driver Programming" on the BeagleBone AI-64

The FastBit **Linux Device Driver Programming using BeagleBone Black (LDD1)**
Udemy course, mapped onto this handbook and redone on the **BeagleBone AI-64**.
Host and board setup lectures are skipped (the beaglebone-ai64 repo covers
them). Every other section has two parts here:

- **Concepts:** the matching lesson in [linux-device-drivers](../device-drivers/README.md).
  The handbook's lessons go deeper than the course, so this folder links to them instead of copying them.
- **Labs:** the course's driver projects, which **you write from scratch** as
  applications in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
  repo (`./scripts/new-app.sh <lab>`), built against the board's kernel and
  tested on the board.

> Checked against the course's *What you'll learn* list: every item has a row below.

## Course map

| # | Course section (BeagleBone Black) | Concepts (handbook lesson) | Lab |
|---|---|---|---|
| 1 | Fundamentals of kernel modules and their syntax; **Makefile and LKM build procedure**: `module_init/exit`, `printk` and log levels, `MODULE_*` macros, in-tree vs out-of-tree builds, Kbuild, cross-compiling, `modinfo`/`insmod`/`rmmod`, module parameters | [00 Kernel module basics](../device-drivers/00-kernel-module-basics/README.md) | [L1](#l1--hello-module-cross-built-for-the-board) |
| 2 | Character drivers: device numbers, `alloc_chrdev_region`, `cdev_init/cdev_add`, `class_create`/`device_create` and udev, `file_operations`, `open/release/read/write/llseek`, `copy_to_user`/`copy_from_user`, error codes | [01 Char devices and file operations](../device-drivers/01-char-devices-and-file-operations/README.md) | [L2](#l2--pcd-a-pseudo-character-device) |
| 3 | Pseudo char driver with **multiple devices**: per-device private data, `container_of`, `filp->private_data`, permission checks | [01](../device-drivers/01-char-devices-and-file-operations/README.md), [02 Kernel memory](../device-drivers/02-kernel-memory-and-data-structures/README.md) | [L3](#l3--pcd_n-n-devices-one-driver) |
| 4 | Platform bus: `platform_device` / `platform_driver`, matching by name and `id_table`, `probe`/`remove`, platform data, `devm_*` managed resources | [06 Device model and device tree](../device-drivers/06-device-model-and-device-tree/README.md) | [L4](#l4--pcd_platform-platform-devices-and-a-platform-driver) |
| 5 | Device tree from scratch: node syntax and properties, `compatible`; kernel APIs to process DT nodes (`of_match_table`, `of_property_read_*` / `device_property_read_*`); device instantiation through DT nodes; **overlays and testing overlays via U-Boot** | [06](../device-drivers/06-device-model-and-device-tree/README.md), [embedded-linux 03](../embedded-linux-step-by-step-using-beaglebone-black/03-device-tree-and-overlays/README.md) | [L5](#l5--pcd_dt-the-same-devices-described-by-device-tree) |
| 5a | **Kernel synchronisation services: mutexes and spinlocks** (protecting the pcd devices from concurrent access) | [03 Kernel synchronisation](../device-drivers/03-kernel-synchronization/README.md) | [L3](#l3--pcd_n-n-devices-one-driver) (locking part) |
| 6 | Linux device model and sysfs: kobjects, `DEVICE_ATTR`, `show`/`store`, attribute groups | [05 sysfs, procfs and debugfs](../device-drivers/05-sysfs-procfs-debugfs/README.md) | L5 (attributes) |
| 7 | Linux GPIO subsystem and pinctrl subsystem: pin groups and functions, the gpiod consumer API, GPIOs from DT | [07 GPIO, I2C and SPI drivers](../device-drivers/07-gpio-i2c-spi-drivers/README.md) | [L6](#l6--gpio_sysfs-a-gpio-driver-with-sysfs-control) |
| 8 | LCD application on top of the GPIO driver | [embedded-linux 10](../embedded-linux-step-by-step-using-beaglebone-black/10-lcd-16x2-application/README.md) | [L7](#l7--lcd-16x2-on-your-gpio-driver) |

**Beyond LDD1** (the handbook covers these too; do them after the labs):
[04 interrupts, timers, deferred work](../device-drivers/04-interrupts-timers-and-deferred-work/README.md),
[08 DMA and mmap](../device-drivers/08-dma-and-mmap/README.md),
[09 kernel debugging and tracing](../device-drivers/09-kernel-debugging-and-tracing/README.md).

## BeagleBone Black → AI-64 differences that matter for the labs

| | BeagleBone Black | BeagleBone AI-64 |
|---|---|---|
| CPU / arch | Cortex-A8, `ARCH=arm`, `zImage` | Cortex-A72, `ARCH=arm64`, `Image` |
| Toolchain | `arm-linux-gnueabihf-` | the GCC 15 the beaglebone-ai64 kernel build downloads (see [linux-device-drivers README](../device-drivers/README.md)) |
| Kernel | 4.x/5.x (course era) | 6.18.x-k3, PREEMPT_RT |
| Boot config / overlays | `uEnv.txt`, `cape_universal` | `extlinux.conf`, `fdtoverlays` |
| GPIO from user space | `/sys/class/gpio` | libgpiod (`/sys/class/gpio` is deprecated) |
| `class_create` | `class_create(THIS_MODULE, name)` | `class_create(name)` (one argument since 6.4) |

**Hardware for the labs:** USB-UART 3.3 V cable, micro SD card + reader,
16x2 LCD + 10 kΩ potentiometer, LEDs, jumper wires, breadboard.

## Labs

Create each lab in the beaglebone-ai64 repo, build it against the board's
kernel, and test it on the board:

```bash
cd ~/…/beaglebone-ai64
./scripts/new-app.sh pcd                         # user/ + kernel/ + test/on-board.sh
./scripts/build-app.sh pcd
BOARD=debian@<board-ip> ./scripts/deploy-app.sh pcd --run
```

Every lab is done when its `test/on-board.sh` passes, `dmesg` shows no
warnings, `rmmod` succeeds, and the module is clean under `W=1` and
`checkpatch.pl --strict`.

### L1 — hello module, cross-built for the board
A module with an `int` and a `charp` parameter, printing at three log levels.
**Accept:** `modinfo` shows the parameters and `vermagic` matches `uname -r` on
the board; `dmesg -l info,warn` filters correctly; `insmod` with a bad
parameter fails cleanly.

### L2 — pcd: a pseudo character device
A 512-byte memory buffer as `/dev/pcd`, with `open`, `release`, `read`,
`write` and `llseek` (SEEK_SET/CUR/END), dynamic major, udev node via
`class`/`device`. **Accept:** `echo hello > /dev/pcd; cat /dev/pcd` prints
`hello`; writing past the end returns `-ENOMEM`; `dd` with odd block sizes
round-trips a file; a failed `init` unwinds every step (use `goto` cleanup).

### L3 — pcd_n: N devices, one driver
Four devices with different sizes and permissions (RDONLY, WRONLY, RDWR),
private data per device found with `container_of`. **Accept:** writing to the
read-only device fails with `-EPERM`; each device keeps its own data; one
`cdev_add` per device or one for the range — explain your choice.
**Locking (course: kernel synchronisation):** run 8 processes that read and
write the same device at once; protect each device's buffer with a `mutex`
(the paths can sleep in `copy_*_user`) and a global open-count with a
`spinlock`. Show the corruption without the locks, then prove it gone; explain
why the buffer needs a mutex and not a spinlock.

### L4 — pcd_platform: platform devices and a platform driver
A "setup" module registers platform devices with platform data (size,
permission, serial number); a driver matches them by `id_table`, allocates
everything with `devm_*`, and creates one char device per probe. **Accept:**
load the two modules in either order and they still bind; `rmmod` of the
setup module calls `remove` for each device; no leaks after 100 load/unload
cycles (`kmemleak` if enabled).

### L5 — pcd_dt: the same devices, described by device tree
Replace the setup module with a DT overlay (`.dtso`): one node per device
with `compatible`, `org,size`, `org,perm`, `org,serial`. The driver supports
both DT and platform-data matching and exposes `max_size` and `serial_number`
as sysfs attributes (writable `max_size`). **Accept:** the overlay loads from
`extlinux.conf`; `/sys/bus/platform/devices/*/max_size` reads and writes;
removing a node from the overlay removes that device.
**Testing the overlay from U-Boot (as in the course):** stop autoboot and apply
it by hand before booting:
```
load mmc 1:1 ${fdt_addr_r} k3-j721e-beagleboneai64.dtb
fdt addr ${fdt_addr_r}; fdt resize 8192
load mmc 1:1 ${loadaddr} overlays/pcd.dtbo; fdt apply ${loadaddr}
fdt print /pcdev-1          # the node is in the tree before Linux starts
load mmc 1:1 ${kernel_addr_r} Image; booti ${kernel_addr_r} - ${fdt_addr_r}
```
(Partition, file names and paths depend on your image; check with `ls mmc 1:1`.)

### L6 — gpio_sysfs: a GPIO driver with sysfs control
A platform driver bound by an overlay that lists several header GPIOs
(`gpios` + `label` per child node). For each, create a device under a class
with `direction`, `value` and `label` attributes, using the **gpiod**
consumer API. **Accept:** `echo out > direction; echo 1 > value` lights an
LED; reading `value` follows a button; invalid input returns `-EINVAL`.

### L7 — LCD 16x2 on your GPIO driver
Port the [embedded-linux 10](../embedded-linux-step-by-step-using-beaglebone-black/10-lcd-16x2-application/README.md)
LCD program to drive the pins through your L6 sysfs attributes, then (stretch)
move the LCD protocol into the kernel as a char driver: `write()` prints text,
an `ioctl` clears and positions the cursor. **Accept:** both versions show IP
and temperature; compare update time with the user-space libgpiod version.

## Progress

Track it in [docs/ROADMAP.md](../../docs/ROADMAP.md#track-f--ldd1-fastbit-course-labs).
