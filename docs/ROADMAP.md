# Roadmap and progress tracker

**The order to follow across all tracks is in [MASTER_ROADMAP.md](MASTER_ROADMAP.md).**
This page is the checklist.

Tick a box when you finish a lesson (README read, programs run and modified,
core rewritten from memory). Fill in the review dates using the schedule in
[LEARNING_METHOD.md](LEARNING_METHOD.md): R1 = +1 day, R2 = +3 days,
R3 = +1 week, R4 = +3 weeks, R5 = +2 months.

The tracks can run in parallel. A good rhythm is 4 days of DSA and
2 days of GStreamer or Linux internals per week. GStreamer and Linux internals
need pointers, memory and debugging (DSA phases 1–2) first. GStreamer 08
(queues and threads) reads much better after Linux internals part 1.

## Track A — DSA

### Phase 1: how the machine works (weeks 1–3)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [00 Foundations](../dsa/00-foundations/README.md) | | | | | | |
| [ ] | [01 Pointers](../dsa/01-pointers/README.md) | | | | | | |
| [ ] | [02 Memory management](../dsa/02-memory-management/README.md) | | | | | | |
| [ ] | [03 Debugging](../dsa/03-debugging/README.md) | | | | | | |
| [ ] | [04 Complexity analysis](../dsa/04-complexity-analysis/README.md) | | | | | | |

### Phase 2: linear structures (weeks 4–6)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [05 Arrays and strings](../dsa/05-arrays-and-strings/README.md) | | | | | | |
| [ ] | [06 Linked lists](../dsa/06-linked-lists/README.md) | | | | | | |
| [ ] | [07 Stacks and queues](../dsa/07-stacks-and-queues/README.md) | | | | | | |
| [ ] | [08 Hashing](../dsa/08-hashing/README.md) | | | | | | |

### Phase 3: trees (weeks 7–9)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [09 Trees](../dsa/09-trees/README.md) | | | | | | |
| [ ] | [10 Heaps and priority queues](../dsa/10-heaps-priority-queues/README.md) | | | | | | |
| [ ] | [11 Tries](../dsa/11-tries/README.md) | | | | | | |
| [ ] | [12 Advanced trees](../dsa/12-advanced-trees/README.md) | | | | | | |

### Phase 4: algorithms (weeks 10–15)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [14 Sorting and searching](../dsa/14-sorting-and-searching/README.md) | | | | | | |
| [ ] | [15 Recursion and backtracking](../dsa/15-recursion-and-backtracking/README.md) | | | | | | |
| [ ] | [13 Graphs](../dsa/13-graphs/README.md) | | | | | | |
| [ ] | [16 Greedy](../dsa/16-greedy/README.md) | | | | | | |
| [ ] | [17 Dynamic programming](../dsa/17-dynamic-programming/README.md) | | | | | | |
| [ ] | [18 Bit manipulation](../dsa/18-bit-manipulation/README.md) | | | | | | |

Graphs come after recursion on purpose: DFS *is* recursion.

### Phase 5: putting it together (week 16+)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [19 System-design structures](../dsa/19-system-design-structures/README.md) | | | | | | |

## Track B — GStreamer (start after DSA phase 2)

| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [00 Concepts](../gstreamer/00-concepts/README.md) | | | | | | |
| [ ] | [01 gst-launch](../gstreamer/01-gst-launch/README.md) | | | | | | |
| [ ] | [02 First pipeline in C](../gstreamer/02-first-pipeline/README.md) | | | | | | |
| [ ] | [03 Bus and messages](../gstreamer/03-bus-and-messages/README.md) | | | | | | |
| [ ] | [04 Dynamic pads](../gstreamer/04-dynamic-pads/README.md) | | | | | | |
| [ ] | [05 Caps and negotiation](../gstreamer/05-caps-and-negotiation/README.md) | | | | | | |
| [ ] | [06 appsrc / appsink](../gstreamer/06-appsrc-appsink/README.md) | | | | | | |
| [ ] | [07 Pad probes](../gstreamer/07-pad-probes/README.md) | | | | | | |
| [ ] | [08 Queues, threads, tee](../gstreamer/08-queues-threads-tee/README.md) | | | | | | |
| [ ] | [09 C++ RAII wrapper](../gstreamer/09-cpp-raii-wrapper/README.md) | | | | | | |
| [ ] | [10 Custom element / plugin](../gstreamer/10-custom-element-plugin/README.md) | | | | | | |
| [ ] | [11 Network streaming](../gstreamer/11-network-streaming/README.md) | | | | | | |
| [ ] | [12 Debugging and tracing](../gstreamer/12-debugging-and-tracing/README.md) | | | | | | |
| [ ] | [13 Performance and zero-copy](../gstreamer/13-performance-zero-copy/README.md) | | | | | | |
| [ ] | [14 Embedded: TDA4VM / BeagleBone AI-64](../gstreamer/14-embedded-tda4vm/README.md) | | | | | | |

## Track C — Linux internals (start after DSA phase 2)

Follow the step-by-step guide and end-of-phase checklists in
[LINUX_GUIDE.md](LINUX_GUIDE.md). Run every program twice, normally and with
`SAN=tsan`.

### Part 0: the system call boundary (week 1)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [00 System calls and file I/O](../linux/internals/00-syscalls-and-file-io/README.md) | | | | | | |

### Part 1: threads and synchronisation (weeks 2–5)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [01 Processes and threads](../linux/internals/01-processes-and-threads/README.md) | | | | | | |
| [ ] | [02 Race conditions and atomics](../linux/internals/02-race-conditions-and-atomics/README.md) | | | | | | |
| [ ] | [03 Mutexes and deadlock](../linux/internals/03-mutexes-and-deadlock/README.md) | | | | | | |
| [ ] | [04 Condition variables](../linux/internals/04-condition-variables/README.md) | | | | | | |
| [ ] | [05 Semaphores](../linux/internals/05-semaphores/README.md) | | | | | | |
| [ ] | [06 Spinlocks and futex](../linux/internals/06-spinlocks-and-futex/README.md) | | | | | | |
| [ ] | [07 Read-write locks, seqlocks and RCU](../linux/internals/07-rwlocks-seqlocks-and-rcu/README.md) | | | | | | |
| [ ] | [08 Barriers, once and thread pools](../linux/internals/08-barriers-once-and-thread-pools/README.md) | | | | | | |

### Part 2: inter-process communication (weeks 6–8)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [09 Pipes and FIFOs (+ IPC overview)](../linux/internals/09-ipc-pipes-and-fifos/README.md) | | | | | | |
| [ ] | [10 Message queues](../linux/internals/10-ipc-message-queues/README.md) | | | | | | |
| [ ] | [11 Shared memory](../linux/internals/11-ipc-shared-memory/README.md) | | | | | | |
| [ ] | [12 Unix domain sockets](../linux/internals/12-ipc-unix-sockets/README.md) | | | | | | |
| [ ] | [13 Signals, eventfd and epoll](../linux/internals/13-signals-eventfd-and-epoll/README.md) | | | | | | |

### Part 3: memory, scheduling and I/O (weeks 9–10)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [14 Virtual memory](../linux/internals/14-virtual-memory/README.md) | | | | | | |
| [ ] | [15 Scheduling and real time](../linux/internals/15-scheduling-and-real-time/README.md) | | | | | | |
| [ ] | [16 Zero-copy and async I/O](../linux/internals/16-zero-copy-and-async-io/README.md) | | | | | | |

## Track D — Linux device drivers (after Track C parts 0–1 and lesson 14)

Kernel modules are build-tested on the PC. Load them on the BeagleBone or in
a VM, never on your desktop kernel.

### Phase 1: first modules (weeks 11–12)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [00 Kernel module basics](../linux/device-drivers/00-kernel-module-basics/README.md) | | | | | | |
| [ ] | [01 Char devices and file operations](../linux/device-drivers/01-char-devices-and-file-operations/README.md) | | | | | | |
| [ ] | [02 Kernel memory and data structures](../linux/device-drivers/02-kernel-memory-and-data-structures/README.md) | | | | | | |

### Phase 2: concurrency and asynchronous events (weeks 13–14)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [03 Kernel synchronisation](../linux/device-drivers/03-kernel-synchronization/README.md) | | | | | | |
| [ ] | [04 Interrupts, timers and deferred work](../linux/device-drivers/04-interrupts-timers-and-deferred-work/README.md) | | | | | | |

### Phase 3: real drivers on real hardware (weeks 15–18)
| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [05 sysfs, procfs and debugfs](../linux/device-drivers/05-sysfs-procfs-debugfs/README.md) | | | | | | |
| [ ] | [06 Device model and device tree](../linux/device-drivers/06-device-model-and-device-tree/README.md) | | | | | | |
| [ ] | [07 GPIO, I2C and SPI drivers](../linux/device-drivers/07-gpio-i2c-spi-drivers/README.md) | | | | | | |
| [ ] | [08 DMA and mmap](../linux/device-drivers/08-dma-and-mmap/README.md) | | | | | | |
| [ ] | [09 Kernel debugging and tracing](../linux/device-drivers/09-kernel-debugging-and-tracing/README.md) | | | | | | |

## Track E — Embedded Linux on the BeagleBone AI-64 (FastBit *Embedded Linux Step by Step*)

Labs run on the board; lab code goes in the beaglebone-ai64 repo. Start
alongside DSA phase 1 (see [MASTER_ROADMAP.md](MASTER_ROADMAP.md)).

| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [00 The boot sequence: BeagleBone Black vs BeagleBone AI-64](../linux/embedded-linux-step-by-step-using-beaglebone-black/00-boot-sequence/README.md) | | | | | | |
| [ ] | [01 Serial console and the U-Boot shell](../linux/embedded-linux-step-by-step-using-beaglebone-black/01-serial-console-and-u-boot/README.md) | | | | | | |
| [ ] | [02 Build U-Boot and the kernel from source](../linux/embedded-linux-step-by-step-using-beaglebone-black/02-build-bootloader-and-kernel/README.md) | | | | | | |
| [ ] | [03 Device tree, pinmux and overlays](../linux/embedded-linux-step-by-step-using-beaglebone-black/03-device-tree-and-overlays/README.md) | | | | | | |
| [ ] | [04 A root filesystem with BusyBox, booted over TFTP and NFS](../linux/embedded-linux-step-by-step-using-beaglebone-black/04-rootfs-busybox-and-nfs/README.md) | | | | | | |
| [ ] | [05 eMMC: flash a new Debian image and boot from it](../linux/embedded-linux-step-by-step-using-beaglebone-black/05-emmc-flashing-and-os-update/README.md) | | | | | | |
| [ ] | [06 Buildroot: a whole system image from one command](../linux/embedded-linux-step-by-step-using-beaglebone-black/06-buildroot/README.md) | | | | | | |
| [ ] | [07 Cross development and remote debugging from an IDE](../linux/embedded-linux-step-by-step-using-beaglebone-black/07-cross-development-and-remote-debugging/README.md) | | | | | | |
| [ ] | [08 User space: LEDs, GPIO and a 7-segment display](../linux/embedded-linux-step-by-step-using-beaglebone-black/08-userspace-leds-gpio-and-7-segment/README.md) | | | | | | |
| [ ] | [09 User space: I2C (MPU-6050, EEPROM), SPI and UART](../linux/embedded-linux-step-by-step-using-beaglebone-black/09-userspace-i2c-mpu6050-eeprom-spi-uart/README.md) | | | | | | |
| [ ] | [10 Project: a 16x2 character LCD driven over GPIO](../linux/embedded-linux-step-by-step-using-beaglebone-black/10-lcd-16x2-application/README.md) | | | | | | |

## Track F — LDD1 (FastBit course labs)

Do each lab right after its concept lesson in Track D; see the
[course map](../linux/linux-device-driver-programming-ldd1/README.md).

| ✓ | Lab | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [L1 hello module, cross-built](../linux/linux-device-driver-programming-ldd1/README.md#l1--hello-module-cross-built-for-the-board) | | | | | | |
| [ ] | [L2 pcd: pseudo character device](../linux/linux-device-driver-programming-ldd1/README.md#l2--pcd-a-pseudo-character-device) | | | | | | |
| [ ] | [L3 pcd_n: N devices, one driver](../linux/linux-device-driver-programming-ldd1/README.md#l3--pcd_n-n-devices-one-driver) | | | | | | |
| [ ] | [L4 pcd_platform](../linux/linux-device-driver-programming-ldd1/README.md#l4--pcd_platform-platform-devices-and-a-platform-driver) | | | | | | |
| [ ] | [L5 pcd_dt + sysfs attributes](../linux/linux-device-driver-programming-ldd1/README.md#l5--pcd_dt-the-same-devices-described-by-device-tree) | | | | | | |
| [ ] | [L6 gpio_sysfs driver](../linux/linux-device-driver-programming-ldd1/README.md#l6--gpio_sysfs-a-gpio-driver-with-sysfs-control) | | | | | | |
| [ ] | [L7 LCD 16x2 on your GPIO driver](../linux/linux-device-driver-programming-ldd1/README.md#l7--lcd-16x2-on-your-gpio-driver) | | | | | | |

## Track G — ROS 2 (DigiKey *Introduction to ROS*, then beyond)

| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [00 What ROS 2 is, and the development container](../robotics/ros2/00-what-is-ros2/README.md) | | | | | | |
| [ ] | [01 The ros2 command line: nodes, topics, services](../robotics/ros2/01-cli-topics-and-services/README.md) | | | | | | |
| [ ] | [02 Publishers and subscribers in Python (rclpy)](../robotics/ros2/02-pub-sub-python/README.md) | | | | | | |
| [ ] | [03 Publishers and subscribers in C++ (rclcpp)](../robotics/ros2/03-pub-sub-cpp/README.md) | | | | | | |
| [ ] | [04 Services: request and response (Python and C++)](../robotics/ros2/04-services/README.md) | | | | | | |
| [ ] | [05 Custom messages and services](../robotics/ros2/05-custom-interfaces/README.md) | | | | | | |
| [ ] | [06 Parameters: configuring nodes](../robotics/ros2/06-parameters/README.md) | | | | | | |
| [ ] | [07 Launch files: starting a whole system](../robotics/ros2/07-launch-files/README.md) | | | | | | |
| [ ] | [08 TF2: coordinate frames, broadcasters and listeners](../robotics/ros2/08-tf2/README.md) | | | | | | |
| [ ] | [09 Talking to microcontrollers (micro-ROS)](../robotics/ros2/09-microcontrollers-micro-ros/README.md) | | | | | | |
| [ ] | [10 QoS, executors and real-time on the board](../robotics/ros2/10-qos-executors-and-real-time/README.md) | | | | | | |
| [ ] | [11 A camera node: GStreamer to ROS 2](../robotics/ros2/11-ros2-camera-pipeline/README.md) | | | | | | |
| [ ] | [12 URDF, simulation and ros2_control](../robotics/ros2/12-urdf-simulation-and-ros2-control/README.md) | | | | | | |
| [ ] | [13 Navigation (Nav2) and the ROS 2 capstone](../robotics/ros2/13-navigation-and-capstone/README.md) | | | | | | |

## Track H — Reinforcement learning (DigiKey *RL for Robotics*, GPU training, deployment)

| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [00 RL foundations: MDPs, policies, PPO from scratch](../robotics/reinforcement-learning/00-rl-foundations/README.md) | | | | | | |
| [ ] | [01 Import a robot CAD model into MuJoCo](../robotics/reinforcement-learning/01-mujoco-robot-model/README.md) | | | | | | |
| [ ] | [02 Train a balance bot with PPO](../robotics/reinforcement-learning/02-ppo-balance-bot/README.md) | | | | | | |
| [ ] | [03 Deploy the policy to the real robot (sim-to-real)](../robotics/reinforcement-learning/03-sim-to-real/README.md) | | | | | | |
| [ ] | [04 Domain randomisation](../robotics/reinforcement-learning/04-domain-randomization/README.md) | | | | | | |
| [ ] | [05 Adding commands to the agent](../robotics/reinforcement-learning/05-command-conditioning/README.md) | | | | | | |
| [ ] | [06 AI-powered RC balance bot (capstone)](../robotics/reinforcement-learning/06-rc-balance-bot-capstone/README.md) | | | | | | |
| [ ] | [07 GPU training at scale](../robotics/reinforcement-learning/07-gpu-training/README.md) | | | | | | |
| [ ] | [08 From a trained policy to a product](../robotics/reinforcement-learning/08-deploy-to-product/README.md) | | | | | | |

## Track I — Microduck

Stages live in [robotics/microduck/learning](../robotics/microduck/learning/README.md);
its checklist there is the detailed one.

| ✓ | Lesson | Done on | R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|---|---|---|
| [ ] | [00 Set up your machine](../robotics/microduck/learning/00-setup.md) | | | | | | |
| [ ] | [01 Foundations](../robotics/microduck/learning/01-foundations.md) | | | | | | |
| [ ] | [02 Meet the robot](../robotics/microduck/learning/02-the-robot.md) | | | | | | |
| [ ] | [03 Control basics](../robotics/microduck/learning/03-control.md) | | | | | | |
| [ ] | [04a How RL works, a beginner's explanation](../robotics/microduck/learning/04a-rl-explained.md) | | | | | | |
| [ ] | [04 Reinforcement learning](../robotics/microduck/learning/04-reinforcement-learning.md) | | | | | | |
| [ ] | [05 Train a duck policy](../robotics/microduck/learning/05-training.md) | | | | | | |
| [ ] | [06 Tour of the brain](../robotics/microduck/learning/06-codebase-tour.md) | | | | | | |
| [ ] | [07 The simulated duck](../robotics/microduck/learning/07-simulation.md) | | | | | | |
| [ ] | [08 A real robot](../robotics/microduck/learning/08-real-robot.md) | | | | | | |
| [ ] | [09 Make it yours: projects, beginner to advanced](../robotics/microduck/learning/09-make-it-yours.md) | | | | | | |
| [ ] | [10 Adding new actions to the duck](../robotics/microduck/learning/10-adding-new-actions.md) | | | | | | |

## Milestone projects

Each one combines several lessons. Build it from scratch in a `projects/` folder.

1. **Memory-checked container library** (after phase 2): vector, list,
   hash map and ring buffer in C, with a test suite run under ASan.
2. **Route planner** (after graphs): load a small road map from a file and
   answer shortest-path queries with Dijkstra and A*.
3. **Frame grabber** (after GStreamer 06): capture from `v4l2src` or
   `videotestsrc`, pull frames with appsink, compute a per-frame histogram in
   C++, and print it.
4. **Multi-process sensor logger** (after Linux internals): a producer
   process writes samples into a shared-memory ring buffer, a logger process
   wakes on an eventfd passed over a Unix socket, and a control process
   changes settings through a message queue. It shuts down cleanly on SIGTERM
   and is clean under TSan within each process.
5. **Streaming camera on the BeagleBone AI-64** (after GStreamer 14): camera →
   hardware encoder → RTP/UDP → laptop, with latency measured using tracers.
