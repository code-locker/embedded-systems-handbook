# Embedded Linux · 06 — Buildroot: a whole system image from one command

## What and why
After building a BusyBox rootfs by hand (lab 04), let Buildroot do it: toolchain, bootloader, kernel, rootfs and an SD image from one configuration. You learn what a build system automates, how to add your own package, and how to keep the configuration in git.

## Labs (on the BeagleBone AI-64)
1. Clone Buildroot, look for a BeagleBone AI-64 / J721E defconfig (`make list-defconfigs | grep -i -e beagle -e j721e`). If none fits, start from the closest K3 defconfig and point it at the beaglebone-ai64 kernel and U-Boot versions in `versions.lock`.
2. Build the image, write it to an SD card, boot it, and note the boot time and image size compared with Debian.
3. Add a package for one of your own lab programs (`package/<name>/Config.in` + `<name>.mk`, or a `BR2_EXTERNAL` tree), rebuild, and run it on the board.
4. Save the configuration with `make savedefconfig` and keep it (as a `BR2_EXTERNAL` tree) in the beaglebone-ai64 repo.

Put lab code in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
repo as an application (`./scripts/new-app.sh <name> --no-kernel` for
user-space labs) so it is cross-built and deployed with that repo's scripts.

## Remember forever
```
make <board>_defconfig ; make menuconfig ; make  → output/images/
BR2_EXTERNAL = your packages + configs outside the Buildroot tree
make savedefconfig ; never commit output/
Buildroot = simple, image-focused ; Yocto = layers, package feeds, larger
```

**Reference:** Buildroot manual (buildroot.org/docs)

---
[← Embedded Linux track](../README.md)
