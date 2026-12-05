# Embedded Linux · 03 — Device tree, pinmux and overlays

## What and why
The kernel does not probe an ARM SoC's buses; the device tree tells it what hardware exists. Learn to read `k3-j721e-beagleboneai64.dts` and its includes, follow a node from `compatible` to the driver's `of_match_table`, decode a pinmux entry, and write an overlay (`.dtso`) that enables an I2C bus or names a GPIO on the P8/P9 headers. Load it with `fdtoverlays` in `extlinux.conf`.

Theory and driver side: [linux-device-drivers 06](../../linux-device-drivers/06-device-model-and-device-tree/README.md) (the overlay there, `esh-demo-overlay.dtso`, is your template).

## Labs (on the BeagleBone AI-64)
1. Decompile the running tree: `dtc -I fs -O dts /proc/device-tree > live.dts`; find the node for the user LEDs.
2. Write an overlay that enables an I2C bus on the header pins, load it, and confirm with `i2cdetect -l`.
3. Break the overlay (wrong phandle) and read the U-Boot / kernel error.

Put lab code in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
repo as an application (`./scripts/new-app.sh <name> --no-kernel` for
user-space labs) so it is cross-built and deployed with that repo's scripts.

## Remember forever
```
dts/dtsi → dtc → dtb ; overlay .dtso → .dtbo applied by U-Boot (fdtoverlays)
compatible = "vendor,device" → matched against driver of_match_table
status = "okay" enables a node ; pinmux selects the pad function
/proc/device-tree = the live tree
```

**Reference:** [GPIO / P8-P9 pinout PDFs](https://github.com/code-locker/beaglebone-ai64/tree/develop/docs/upstream/TDA4VM-TRM/GPIO)

---
[← Embedded Linux track](../README.md)
