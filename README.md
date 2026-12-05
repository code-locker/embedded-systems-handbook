# DSA + GStreamer — learn once, remember forever

A hands-on course in **C and C++** that goes from first principles to advanced
topics in these tracks:

| Track | What you learn |
|---|---|
| [**DSA**](dsa/README.md) | How the machine really works (compilation, pointers, stack/heap memory, debugging), then every core data structure and algorithm, up to graphs, advanced trees, dynamic programming and system-design structures. |
| [**Linux internals**](linux/internals/README.md) | System calls and file I/O; concurrency: processes and threads, atomics and memory ordering, mutexes, condition variables, semaphores, spinlocks and futexes, rwlocks/seqlocks/RCU, barriers and thread pools; then pipes, FIFOs, message queues, shared memory, Unix sockets, signals, eventfd and epoll; then virtual memory, real-time scheduling and zero-copy / io_uring. Every program is checked under ThreadSanitizer too. |
| [**Linux device drivers**](linux/device-drivers/README.md) | Kernel modules from "hello" to real drivers: char devices and ioctl, kernel memory, kernel locking, interrupts and deferred work, sysfs/procfs/debugfs, the device model and device tree, GPIO/I2C/SPI drivers, DMA and mmap, and kernel debugging/tracing, for the BeagleBone AI-64. |
| [**GStreamer**](gstreamer/README.md) | Multimedia pipelines from `gst-launch-1.0` one-liners to C/C++ applications, appsrc/appsink, pad probes, custom elements, network streaming, debugging, zero-copy, and embedded use on the BeagleBone AI-64 (TDA4VM). |
| [**Embedded Linux**](linux/embedded-linux-step-by-step-using-beaglebone-black/README.md) | Labs from FastBit's *Embedded Linux Step by Step*, redone on the BeagleBone AI-64: boot chain (ROM → SPL → TF-A/OP-TEE → U-Boot → kernel), U-Boot shell, building U-Boot and the kernel, device tree overlays, a BusyBox rootfs over TFTP/NFS, GPIO/I2C/SPI/UART from user space, a 16x2 LCD. |
| [**LDD1 labs**](linux/linux-device-driver-programming-ldd1/README.md) | FastBit's *Linux Device Driver Programming (LDD1)* mapped onto the driver track, with its driver projects (pcd, multi-device pcd, platform and device-tree drivers, sysfs attributes, a GPIO sysfs driver, an LCD) written from scratch for the AI-64. |
| [**Robotics**](robotics/README.md) | Three separate tracks: [ROS 2](robotics/ros2/README.md) (DigiKey *Introduction to ROS*, then real-time, cameras, simulation, Nav2), [reinforcement learning](robotics/reinforcement-learning/README.md) (DigiKey *RL for Robotics*: MuJoCo, PPO, sim-to-real, then GPU training and deploying a policy), and the [microduck](robotics/microduck/README.md) learning path against the latest pollen-robotics code. |

More tracks are on the way, each arriving as its own PR: **ARM architecture**
and **protocols** (UART, I2C, SPI, CAN, USB, TCP/IP).

Every lesson is a folder with a **README that explains the concept** (with
analogies, ASCII diagrams, real-world uses, pitfalls and a recall card) and
**runnable programs** in C and C++. Each program checks its own results, so
`make test` proves all of them still work.

## Quick start

```bash
sudo apt install build-essential gdb valgrind \
     libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev \
     gstreamer1.0-tools gstreamer1.0-plugins-good gstreamer1.0-plugins-bad

make test                 # build + run every DSA program (ASan + UBSan on)
make test-tsan            # linux/internals again under ThreadSanitizer (races, deadlocks)
make test-gst             # build + run every GStreamer program (headless)

# one program at a time (this is how you study):
make run P=dsa/01-pointers/c/01_pointer_basics.c
```

More in [docs/SETUP.md](docs/SETUP.md).

## How to study (read this first)

0. **[docs/MASTER_ROADMAP.md](docs/MASTER_ROADMAP.md)** is the start-here
   page: every track in one sequence, phase by phase, with what to practise
   where (this PC, the BeagleBone AI-64 via the
   [beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo, a GPU).
   [docs/LINUX_GUIDE.md](docs/LINUX_GUIDE.md) details the Linux internals and driver tracks.
1. **[docs/LEARNING_METHOD.md](docs/LEARNING_METHOD.md)** explains how to make it
   stick: active recall, rebuilding from a blank file, spaced review.
2. **[docs/ROADMAP.md](docs/ROADMAP.md)** is the order to follow, with checkboxes
   and the review schedule.
3. For each lesson: read the README → run the programs → change them and break
   them → close everything and rewrite the core from memory → answer the
   self-test questions out loud.

## Layout

```
.
├── docs/                    learning method, roadmap, setup, conventions
├── dsa/
│   ├── 00-foundations       compilation, types, UB, C vs C++
│   ├── 01-pointers          everything about pointers, with memory pictures
│   ├── 02-memory-management stack / heap / segments / allocators / RAII / smart ptrs
│   ├── 03-debugging         gdb, valgrind, sanitizers, core dumps (buggy programs to hunt)
│   ├── 04-complexity-analysis
│   ├── 05-arrays-and-strings
│   ├── 06-linked-lists      incl. the Linux kernel list_head
│   ├── 07-stacks-and-queues incl. ring buffers and a lock-free SPSC queue
│   ├── 08-hashing
│   ├── 09-trees             BST, AVL, red-black
│   ├── 10-heaps-priority-queues
│   ├── 11-tries
│   ├── 12-advanced-trees    segment tree, Fenwick, B-tree, skip list
│   ├── 13-graphs            types, BFS/DFS, shortest paths, MST, SCC, flow, where used
│   ├── 14-sorting-and-searching
│   ├── 15-recursion-and-backtracking
│   ├── 16-greedy
│   ├── 17-dynamic-programming
│   ├── 18-bit-manipulation  incl. embedded register manipulation
│   └── 19-system-design-structures  LRU, pools, timer wheels, rate limiters
├── gstreamer/
│   ├── 00-concepts … 14-embedded-tda4vm
├── linux/                   everything Linux (order: linux/README.md)
│   ├── internals/           00-syscalls-and-file-io … 16-zero-copy-and-async-io
│   ├── device-drivers/      00-kernel-module-basics … 09-kernel-debugging-and-tracing
│   ├── embedded-linux-step-by-step-using-beaglebone-black/   FastBit course: board labs 00–10
│   └── linux-device-driver-programming-ldd1/                 FastBit course: map + driver labs L1–L7
├── robotics/
│   ├── ros2/                NN-lessons, ws/ (your packages), upstream/ (course repo, ignored)
│   ├── reinforcement-learning/  NN-lessons, work/ (yours), upstream/ (course repo, ignored)
│   └── microduck/           learning/ (the course, yours), upstream/ (pollen-robotics, ignored)
├── scripts/run-all.sh
├── scripts/sync-upstream.sh clone / fast-forward every track's upstream/ repos
├── scripts/fetch-videos.sh  download course playlists into ignored <track>/videos/
├── skills/                  Claude skills for maintaining this repo (.claude/skills -> skills/)
└── Makefile                 builds every .c/.cpp as its own program into build/
```

## Conventions

Every lesson has the same shape, so once you know one you can find your way
around all of them. See [docs/CONVENTIONS.md](docs/CONVENTIONS.md).
