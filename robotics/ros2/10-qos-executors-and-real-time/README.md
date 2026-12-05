# ROS 2 · 10 — QoS, executors and real-time on the board

*Beyond the video series: this is what takes you from "I followed the course" to "I can build and debug a ROS 2 robot".*

**Builds on:** linux-internals 15 (scheduling and real time), linux-device-drivers 09 (tracing).

## What to learn
Mastery past the playlist: choose QoS profiles (reliability, durability, history, deadline, liveliness) per topic; use single/multi-threaded and events executors and callback groups; run a control node on the PREEMPT_RT kernel with `SCHED_FIFO`, locked memory (`mlockall`) and pre-allocated messages. Measure with `ros2_tracing` + LTTng and with your own latency probe from lesson 03.

## Hands-on
1. Build a 1 kHz control-loop node on the board; report worst-case latency with and without PREEMPT_RT tuning (isolcpus, irq affinity).
2. Show a QoS mismatch with `ros2 doctor` and fix it.
3. Trace callback durations with ros2_tracing and find the slowest one.

## Done when
You can explain every design choice in your solution to someone else, and
the result runs on the BeagleBone AI-64, not only in the container.

---
[← ROS 2 track](../README.md)
