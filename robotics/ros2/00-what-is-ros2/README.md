# ROS 2 · 00 — What ROS 2 is, and the development container

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/ros2` once):
- [Part 1: What is the Robot Operating System?](https://www.youtube.com/watch?v=mjrxf8EFSb8&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/01-Introduction_to_ROS_Part_1_-_What_is_the_Robot_Operating_System_DigiKey.mp4)

## Why this exists
A robot is many programs (drivers, estimators, planners, UIs) that must exchange data at different rates, on one or several computers, written in different languages. ROS 2 is the plumbing that lets them find each other and talk, plus the tools to record, replay, visualise and launch them.

## Mental model
ROS 2 is a **post office with named mailboxes**. A *node* is one program (one resident). A *topic* is a named mailbox anyone can post to and anyone can subscribe to. Underneath, the postal service is **DDS**: it discovers peers on the network by multicast, so there is no central master (ROS 1 had one).

```
  ┌────────── your code (rclpy / rclcpp) ──────────┐
  │                 rcl  (C, common logic)         │
  │                 rmw  (middleware interface)    │
  │   DDS: Fast DDS | Cyclone DDS | Zenoh (rmw_zenoh)│
  └──────────────── UDP multicast / shared memory ─┘
```

## Hands-on (on the PC, in the course container)
1. Install Docker and build the course image from the upstream clone:
   ```bash
   scripts/sync-upstream.sh robotics/ros2
   cd robotics/ros2/upstream/introduction-to-ros
   docker build -t env-ros2 .
   ```
2. Run it with **your** workspace mounted, not the upstream one, so everything you write is tracked in this repo:
   ```bash
   docker run --rm -it -e PUID=$(id -u) -e PGID=$(id -g) -p 3000:3000 \
       -v "$PWD/../../ws:/config/workspace" env-ros2
   ```
   Browse to http://localhost:3000.
3. In the container: `ros2 run demo_nodes_cpp talker` in one terminal, `ros2 run demo_nodes_py listener` in another. A C++ node and a Python node talk without knowing about each other.
4. `ros2 doctor --report | head -40`: find the distro, the RMW implementation and the network interfaces.

## On the BeagleBone AI-64
ROS 2 binaries target Ubuntu; the BeagleBone AI-64 runs Debian. The reliable options are (a) Docker `ros:jazzy-ros-base` (arm64) on the board, or (b) a source build of `ros-base`. Do (a) now: `docker run --rm -it --net=host ros:jazzy-ros-base ros2 run demo_nodes_cpp talker` on the board, and the listener on your PC. If the listener hears the board, DDS discovery crosses your LAN (same `ROS_DOMAIN_ID`, multicast allowed).

Keep board-side code as an application in the
[beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo
(`applications/<name>/`) when it needs drivers or cross-builds; keep ROS 2
packages in [`../ws/src/`](../ws/README.md) here.

## Exercises
1. Run talker in the container and listener on the board (or the other way round). If nothing arrives, find out why with `ros2 multicast send` / `ros2 multicast receive`.
2. Set `ROS_DOMAIN_ID=42` on one side only. Explain what happens and why.
3. Switch the middleware with `RMW_IMPLEMENTATION=rmw_cyclonedds_cpp` (install it first) and confirm both ends still talk.

## Remember forever
```
node = one process role; topic = named, typed, many-to-many stream
service = request/response; action = long goal + feedback + cancel
no master: DDS discovers peers by multicast; ROS_DOMAIN_ID partitions them
rclpy/rclcpp → rcl → rmw → DDS (swappable)
distro used here: Jazzy (LTS)
```

## Self-test questions
1. Why did ROS 2 drop the ROS 1 master, and what replaced it?
2. What does `ROS_DOMAIN_ID` change at the network level?
3. Name the four layers between your node and the wire.

---
[← ROS 2 track](../README.md)
