# Embedded Linux · 05 — eMMC: flash a new Debian image and boot from it

## What and why
The course updates the BeagleBone Black's eMMC to a new Debian release. On the AI-64 the idea is the same: boot a known-good image from the SD card, write a new image to the on-board eMMC, then boot from the eMMC. Learn where each boot file lives on the eMMC, how the board picks SD versus eMMC (the boot button and the boot-mode pins; see the SRM), and how to recover when an eMMC update goes wrong.

## Labs (on the BeagleBone AI-64)
1. Write the current BeagleBoard AI-64 Debian image to an SD card (`bmaptool copy` or `dd` + `sync`), boot it, and identify the eMMC device (`lsblk`, `/dev/mmcblk0` vs `mmcblk1`).
2. Flash the eMMC from the running SD system (the image's flasher script, or `dd` of the image + `growpart`/`resize2fs`); boot without the SD card and confirm with `findmnt /`.
3. Break the eMMC boot on purpose (rename `extlinux.conf`), then recover by booting from SD and repairing it. Write down the recovery procedure.
4. Compare the image's partition table (`sfdisk -l`) with the BeagleBone Black layout: what is in the boot partition on each board?

Put lab code in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
repo as an application (`./scripts/new-app.sh <name> --no-kernel` for
user-space labs) so it is cross-built and deployed with that repo's scripts.

## Remember forever
```
SD = known-good rescue; eMMC = production
boot source chosen by boot-mode pins / boot button (see the SRM)
bmaptool copy img.bmap → fast, verified writes ; always sync before eject
eMMC update needs a rollback plan: keep the SD rescue card
```

**Reference:** BBAI64 System Reference Manual (boot modes), [docs/upstream/](https://github.com/code-locker/beaglebone-ai64/tree/develop/docs/upstream)

---
[← Embedded Linux track](../README.md)
