# Embedded Linux · 00 — The boot sequence: BeagleBone Black vs BeagleBone AI-64

## What and why
The course teaches the AM335x (BeagleBone Black) chain. The AI-64's TDA4VM chain has more stages because of its security and multi-core design. Learn both side by side:

```
 BeagleBone Black (AM335x)                 BeagleBone AI-64 (TDA4VM / J721E)
 ─────────────────────────                 ─────────────────────────────────
 ROM code (Cortex-A8)                      ROM code on the R5F (MCU domain)
   │ loads MLO (SPL) into SRAM               │ loads tiboot3.bin = R5 SPL + TIFS/SYSFW
   ▼                                         ▼
 SPL: init DDR, load u-boot.img            R5 SPL: init DDR, start sysfw, load tispl.bin
   ▼                                         │   tispl.bin = TF-A BL31 + OP-TEE + DM fw + A72 SPL
 U-Boot: read uEnv.txt                       ▼
   ▼                                       A72 SPL → u-boot.img (A72 U-Boot proper)
 zImage + am335x-boneblack.dtb               ▼
   ▼                                       U-Boot reads extlinux/extlinux.conf
 kernel → rootfs → init                      ▼
                                           Image + k3-j721e-beagleboneai64.dtb (+ overlays)
                                             ▼
                                           kernel (EL1, under TF-A at EL3) → rootfs → systemd
```

## Labs (on the BeagleBone AI-64)
1. Read the BBAI64 System Reference Manual boot section (`docs/upstream/` in the beaglebone-ai64 repo) and the TRM's initialization chapter; write the table above from memory.
2. On a running board: `dmesg | head -50`, `cat /proc/cmdline`, `ls /boot/firmware` (or the boot partition) — identify every file from the diagram.
3. Explain why the AI-64 boots on the R5 first, and what TIFS/SYSFW does that the AM335x had no need for.

Put lab code in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
repo as an application (`./scripts/new-app.sh <name> --no-kernel` for
user-space labs) so it is cross-built and deployed with that repo's scripts.

## Remember forever
```
ROM → SPL → U-Boot → kernel → init (BBB)
TDA4VM: ROM(R5) → tiboot3 (R5 SPL+SYSFW) → tispl (TF-A, OP-TEE, DM, A72 SPL) → u-boot.img → extlinux → Image+DTB
SPL exists because DDR is not yet initialised; it runs from on-chip SRAM
TF-A = EL3 secure monitor; OP-TEE = secure OS; DM firmware = device/power manager on R5
```

**Reference:** [docs/build/BUILD.md](https://github.com/code-locker/beaglebone-ai64/blob/develop/docs/build/BUILD.md), [UBOOT-STANDALONE.md](https://github.com/code-locker/beaglebone-ai64/blob/develop/docs/build/UBOOT-STANDALONE.md)

---
[← Embedded Linux track](../README.md)
