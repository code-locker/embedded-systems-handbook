# Embedded Linux · 07 — Cross development and remote debugging from an IDE

## What and why
The course develops C applications in Eclipse and runs them on the board. The workflow is what matters, not the IDE: cross-compile on the PC, copy to the board, run, and debug remotely with `gdbserver`. Set it up once in VS Code (or Eclipse) and use it for every user-space lab after this one.

## Labs (on the BeagleBone AI-64)
1. Cross-compile a hello program with the beaglebone-ai64 CMake toolchain (`applications/cmake/toolchain-aarch64.cmake`) and deploy it with `scripts/deploy-app.sh`.
2. On the board: `gdbserver :2345 ./app`. On the PC: `gdb-multiarch ./app`, then `target remote <board-ip>:2345`; set a breakpoint, step, print variables.
3. Configure the IDE to build, deploy and attach in one keystroke (VS Code `launch.json` with `miDebuggerServerAddress`, or an Eclipse *C/C++ Remote Application* configuration).
4. Debug a crash from a core dump the board produced (`ulimit -c unlimited`; `gdb-multiarch app core`), using what [dsa 03](../../../dsa/03-debugging/README.md) taught you.

Put lab code in the [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64)
repo as an application (`./scripts/new-app.sh <name> --no-kernel` for
user-space labs) so it is cross-built and deployed with that repo's scripts.

## Remember forever
```
cross-compile on PC → scp/deploy → run on board
board: gdbserver :2345 ./app   PC: gdb-multiarch app; target remote ip:2345
keep debug symbols on the PC; strip the copy on the board
sysroot must match the board's libraries (set sysroot in gdb)
```

**Reference:** [applications/README.md](https://github.com/code-locker/beaglebone-ai64/blob/develop/applications/README.md)

---
[← Embedded Linux track](../README.md)
