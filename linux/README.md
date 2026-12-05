# Linux — user space, kernel, and the board

Four folders, two kinds:

| Folder | What it is | Runs where |
|---|---|---|
| [internals/](internals/README.md) | Handbook track C: system calls, threads, locks, IPC, virtual memory, real time. Self-testing C/C++ programs. | PC (`make test`, `make test-tsan`), then the board |
| [device-drivers/](device-drivers/README.md) | Handbook track D: kernel modules, from "hello" to GPIO/I2C/SPI, DMA and tracing. | build on PC (`make drivers`), load on the board |
| [embedded-linux-step-by-step-using-beaglebone-black/](embedded-linux-step-by-step-using-beaglebone-black/README.md) | FastBit Udemy course (track E), redone on the BeagleBone AI-64: boot chain, U-Boot, kernel, rootfs, Buildroot, user-space hardware labs. | the board |
| [linux-device-driver-programming-ldd1/](linux-device-driver-programming-ldd1/README.md) | FastBit Udemy course LDD1 (track F): each course section mapped to `device-drivers/`, plus driver labs L1–L7. | the board |

The two **handbook tracks** teach the concepts with programs that test
themselves. The two **course folders** (named after the Udemy courses) say
which lecture maps to which lesson and give the hands-on labs you build on the
board in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo.

## Order

```
 internals 00          ─┐
 embedded-linux 00–01   ├─ weeks 1–3
 internals 01–04       ─┤
 embedded-linux 02,03,05,07 ┤ weeks 4–9
 internals 05–16       ─┤
 embedded-linux 04,06,08–10 ┤ weeks 10–15
 device-drivers NN  →  ldd1 lab for the same topic   weeks 16–24
```

Week-by-week detail and the gates between phases:
[docs/MASTER_ROADMAP.md](../docs/MASTER_ROADMAP.md). Checkboxes:
[docs/ROADMAP.md](../docs/ROADMAP.md).
