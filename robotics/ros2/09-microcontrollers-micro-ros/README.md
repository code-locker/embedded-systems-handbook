# ROS 2 · 09 — Talking to microcontrollers (micro-ROS)

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/ros2` once):
- [Part 12: Talking to Microcontrollers](https://www.youtube.com/watch?v=GIxoTWuxcXg&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/12-Introduction_to_ROS_Part_12_-_Talking_to_Microcontrollers.mp4)

## Why this exists
Motors, encoders and IMUs are often driven by a microcontroller with hard real-time loops. micro-ROS puts a ROS 2 node on the MCU, bridged to the main computer by an agent.

## Mental model
```
 MCU (micro-ROS client, rclc, XRCE-DDS) ──UART/USB/UDP──► micro-ROS agent (Linux) ──DDS──► ROS 2 graph
```
The MCU speaks the lightweight DDS-XRCE protocol; the agent translates to full DDS. Static memory only, no malloc after init: the same discipline as [dsa 19 memory pools](../../../dsa/19-system-design-structures/README.md).

## Hands-on (on the PC, in the course container)
Follow the video with your microcontroller (ESP32 / Pico / STM32): build a micro-ROS publisher, run the agent in the container (`ros2 run micro_ros_agent micro_ros_agent serial --dev /dev/ttyUSB0`), and see the MCU's topic in `ros2 topic list`. The course's `pibot_pkg` shows the Linux side.

## On the BeagleBone AI-64
Run the **agent on the BeagleBone AI-64** with the MCU on one of its UARTs (P8/P9 header UART, see the embedded-linux UART lab). Measure the rate and jitter of the MCU topic as seen by the board.

Keep board-side code as an application in the
[beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo
(`applications/<name>/`) when it needs drivers or cross-builds; keep ROS 2
packages in [`../ws/src/`](../ws/README.md) here.

## Exercises
1. Publish an MCU timestamp and measure one-way latency through the agent.
2. Add a subscription on the MCU that sets a PWM duty cycle.
3. Unplug the MCU and make the agent and the MCU recover automatically.

## Remember forever
```
micro-ROS = rclc on MCU + XRCE-DDS + agent on Linux
transport: serial, USB-CDC, UDP
static allocation only
agent: ros2 run micro_ros_agent micro_ros_agent serial --dev ...
```

## Self-test questions
1. Why can't the MCU speak full DDS?
2. What is lost if the agent restarts?
3. How would you timestamp MCU data so TF2 can use it?

---
[← ROS 2 track](../README.md)
