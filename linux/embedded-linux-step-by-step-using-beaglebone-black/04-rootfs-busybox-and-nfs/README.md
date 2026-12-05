# Embedded Linux · 04 — A root filesystem with BusyBox, booted over TFTP and NFS

## What and why
Build the smallest Linux userland that boots: BusyBox (static, cross-compiled for aarch64), `/etc/inittab`, an `rcS` that mounts `proc`, `sys`, `devtmpfs`, and a shell on the serial console. Then boot the kernel over TFTP with the root filesystem on NFS from your PC, so a rebuild needs no SD card shuffle.

### Networking first

TFTP and NFS boot need a working network between the PC and the board. Set it up and understand it: a static IP on both ends (or DHCP reservation), `ip addr`/`ip route`, `ssh`/`scp` with keys, and internet access for the board through the PC (USB networking or Ethernet with NAT: `sysctl net.ipv4.ip_forward=1` plus an `iptables`/`nft` masquerade rule) when there is no router.

## Labs (on the BeagleBone AI-64)
1. Build BusyBox (`make defconfig`, enable static, `make CROSS_COMPILE=... install CONFIG_PREFIX=rootfs`), add `/dev`, `/proc`, `/sys`, `/etc/inittab`, `/etc/init.d/rcS`.
2. Boot it with root on NFS using [TFTP-BOOT.md](https://github.com/code-locker/beaglebone-ai64/blob/develop/docs/build/TFTP-BOOT.md) and `root=/dev/nfs nfsroot=<pc-ip>:<path>,v3 ip=dhcp`.
3. Copy a statically-linked program from this handbook (`make SAN=0` + `-static`) into the rootfs and run it. Then copy one of your kernel modules and `insmod` it.

Put lab code in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
repo as an application (`./scripts/new-app.sh <name> --no-kernel` for
user-space labs) so it is cross-built and deployed with that repo's scripts.

## Remember forever
```
rootfs minimum: /bin/busybox + links, /dev (devtmpfs), /proc, /sys, /etc/inittab, rcS
kernel → /sbin/init (BusyBox init) → inittab → rcS → getty/shell
NFS root: root=/dev/nfs nfsroot=ip:/path,v3 ip=dhcp ; TFTP: tftp ${kernel_addr_r} Image
```

**Reference:** [TFTP-BOOT.md](https://github.com/code-locker/beaglebone-ai64/blob/develop/docs/build/TFTP-BOOT.md)

---
[← Embedded Linux track](../README.md)
