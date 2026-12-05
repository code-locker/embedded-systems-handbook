# Master roadmap — everything, in order

This is the one page that tells you **what to study next**. It sequences every
track in this handbook, the two FastBit Udemy courses, the two DigiKey YouTube
series and the microduck into one path. Each track's own README gives the
lessons; [ROADMAP.md](ROADMAP.md) has the checkboxes and review dates.

## The tracks and where each lives

| Track | Folder | Source course | Practise on |
|---|---|---|---|
| A. DSA in C/C++ | [dsa/](../dsa/README.md) | — | PC (`make run`) |
| B. GStreamer | [gstreamer/](../gstreamer/README.md) | — | PC, then the board |
| C. Linux internals | [linux/internals/](../linux/internals/README.md) | — | PC, then the board |
| D. Linux device drivers | [linux/device-drivers/](../linux/device-drivers/README.md) | — (concepts) | build on PC, load on the board |
| E. Embedded Linux | [linux/embedded-linux-step-by-step-…/](../linux/embedded-linux-step-by-step-using-beaglebone-black/README.md) | FastBit *Embedded Linux Step by Step* | BeagleBone AI-64 |
| F. LDD1 labs | [linux/linux-device-driver-programming-ldd1/](../linux/linux-device-driver-programming-ldd1/README.md) | FastBit *LDD1* | BeagleBone AI-64 |
| G. ROS 2 | [robotics/ros2/](../robotics/ros2/README.md) | DigiKey *Introduction to ROS* | container on PC + the board |
| H. Reinforcement learning | [robotics/reinforcement-learning/](../robotics/reinforcement-learning/README.md) | DigiKey *RL for Robotics* | PC / GPU + a balance bot |
| I. Microduck | [robotics/microduck/](../robotics/microduck/README.md) | pollen-robotics/microduck | GPU PC + simulator + robot |

### Two repos, two jobs

```
 embedded-systems-handbook  (this repo)          beaglebone-ai64
 ───────────────────────────────────────         ─────────────────────────────────────
 concepts, lessons, lab guides, recall cards     boot chain + kernel build scripts
 host programs that self-test (make test)        your board applications: applications/<lab>/
 kernel modules build-tested (make drivers)      cross-build → deploy → test/on-board.sh
 upstream/ clones of course repos (ignored)      the kernel tree your modules build against
```

Rule of thumb: **learn and self-test here; anything that must run on the
board becomes an application in beaglebone-ai64** (`./scripts/new-app.sh`).

### Never mix your work with upstream code

Course repos and microduck are cloned into each track's git-ignored
`upstream/` folder and kept pristine and current:

```bash
scripts/sync-upstream.sh --all                 # or one track: scripts/sync-upstream.sh robotics/microduck
```

Your code goes in the track's own folder (`robotics/ros2/ws/`,
`robotics/reinforcement-learning/work/`, `robotics/microduck/learning/`) or in
beaglebone-ai64.

## The sequence

Times assume about 2–3 focused hours on weekdays and a longer weekend
session. Each phase runs two or three lanes in parallel: a **main** lane
(most days) and **side** lanes (one or two sessions a week). Do not start a
phase until you pass the previous phase's **gate**.

```
 weeks  1    4    8   12   16   20   24   28   32   36   40   44   48   52   56+
 A DSA  ████████████████████████░░░░░░░░                                (░ = review)
 C Lin       ████████████████████
 E EmbL ░░░░░░██████████████
 D/F Drv                     ██████████████████
 B Gst                ░░░░░░░░░░░░░░░████████████
 G ROS2                                      ████████████░░░░░░░
 H RL                                                  ████████████████
 I Duck                                                          ██████████████→
```

### Phase 0 — the machine and the board (weeks 1–3)

| Lane | Do |
|---|---|
| main | DSA 00–04: foundations, pointers, memory, debugging, complexity |
| side | Embedded Linux 00–01: boot sequence, SoC tour and boot modes (BBB vs AI-64); serial console, U-Boot shell, `extlinux.conf`/`boot.scr` from scratch |

**Gate:** you can draw a process's memory map and explain a segfault from a
gdb backtrace; you can stop U-Boot on the board and boot the kernel by hand.

### Phase 1 — data structures, threads, your own kernel (weeks 4–9)

| Lane | Do |
|---|---|
| main | DSA 05–08 (arrays → hashing); Linux internals 00–04 (syscalls, threads, races, mutexes, condvars) |
| side | Embedded Linux 02, 03, 05, 07: build U-Boot and the kernel; device tree, board files and overlays; flash and recover the eMMC; cross-compile and debug remotely with gdbserver from the IDE |

**Gate:** milestone project 1 (container library under ASan) works; the board
boots a kernel **you** built, with an overlay **you** wrote.

### Phase 2 — IPC, memory, user-space hardware (weeks 10–15)

| Lane | Do |
|---|---|
| main | Linux internals 05–16 (semaphores … RCU, all IPC, epoll, virtual memory, real time, zero-copy) |
| side 1 | Embedded Linux 04, 06, 08–10: networking + BusyBox rootfs over TFTP/NFS, Buildroot, LEDs/GPIO/7-segment, I2C tools + MPU-6050 tilt + EEPROM + SPI/UART, the 16x2 LCD |
| side 2 | DSA 09–12 (trees), lighter pace |
| start | GStreamer 00–05 (one session a week) |

**Gate:** milestone 4 (multi-process sensor logger) clean under TSan; the LCD
shows the board's IP and temperature from user space; a Buildroot image you
configured boots the board.

### Phase 3 — kernel drivers + LDD1 (weeks 16–24)

Concepts from [linux-device-drivers](../linux/device-drivers/README.md), then
the matching [LDD1](../linux/linux-device-driver-programming-ldd1/README.md) lab on the board, lesson by lesson:

| Weeks | Concepts | LDD1 course sections | Lab on the board |
|---|---|---|---|
| 16–17 | 00 module basics, 01 char devices | 1–3 | L1 hello, L2 pcd, L3 pcd_n |
| 18 | 02 kernel memory, 03 synchronisation | 5a (mutex, spinlock) | L3 locking part: 8 processes hammer pcd_n |
| 19–20 | 06 device model and device tree, 05 sysfs | 4–6 | L4 pcd_platform, L5 pcd_dt + attributes |
| 21–22 | 07 GPIO/I2C/SPI, 04 interrupts | 7–8 | L6 gpio_sysfs, L7 LCD on your driver; button IRQ |
| 23–24 | 08 DMA and mmap, 09 debugging and tracing | (beyond) | ftrace/trace-cmd your own drivers |

Side lanes: DSA 13–18 (algorithms) one or two sessions a week; GStreamer
06–10.

**Gate:** you can write a DT-bound platform driver with sysfs attributes and
an IRQ from a blank file, and debug it with ftrace when it misbehaves.

### Phase 4 — media and ROS 2 (weeks 25–32)

| Lane | Do |
|---|---|
| main | ROS 2 00–09 with every board lab (LED service, IMU publisher, micro-ROS agent on the board) |
| side | GStreamer 11–14 (network streaming, tracing, zero-copy, TDA4VM); DSA 19 |
| projects | milestone 5 (streaming camera on the AI-64); ROS 2 11 (camera node) joins GStreamer and ROS 2 |

**Gate:** your board publishes IMU + camera + TF into ROS 2 and you can debug
the graph with the CLI, bags and rqt.

### Phase 5 — learning to control (weeks 33–40)

| Lane | Do |
|---|---|
| main | RL 00–06: foundations, MuJoCo model, PPO balance bot, sim-to-real, domain randomisation, commands, RC capstone |
| side | ROS 2 10, 12, 13 (real-time, URDF + ros2_control, Nav2) |

**Gate:** a policy you trained balances a real robot, and you can list every
sim-to-real fix you needed.

### Phase 6 — scale and ship (weeks 41–48)

| Lane | Do |
|---|---|
| main | RL 07 GPU training (get the NVIDIA driver working or rent a GPU), RL 08 deploy to product (ONNX Runtime on the AI-64, RT loop, safety layer) |
| side | Microduck stages 0–5 (setup → training), using RL 07 for the GPU |

**Gate:** you trained the microduck walking policy and its ONNX passes
microduck exercise 04's check.

### Phase 7 — a complete robot (weeks 49+)

Microduck stages 6–10: codebase tour (Rust daemons, IPC, the 50 Hz loop),
simulation, the real robot, your own improvements and new actions. Everything
from the earlier phases shows up here: IPC and epoll (C), drivers and the
device tree (D/F), GStreamer (B), control loops and RL (H).

**Final capstone:** pick one —
1. Run a microduck-style policy loop on the **BeagleBone AI-64** (ONNX Runtime,
   PREEMPT_RT, your own servo/IMU drivers) driving a real robot.
2. Bridge the microduck to ROS 2 (a gateway node publishing its observations
   and accepting velocity commands), with a bag-based regression test.
3. Ship a new trained skill to the microduck upstream as a PR from your fork.

## Keeping it

- Every lesson ends with a recall card; review them on the schedule in
  [LEARNING_METHOD.md](LEARNING_METHOD.md) (R1 +1 day … R5 +2 months).
- From phase 2 on, keep **one review session a week** for DSA and Linux
  internals cards, even while working on robotics: that lane does not end.
- When you get stuck for more than an hour, write the question down in the
  track's notes and move to a side lane; come back the next day.
