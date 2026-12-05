# ROS 2 · 12 — URDF, simulation and ros2_control

*Beyond the video series: this is what takes you from "I followed the course" to "I can build and debug a ROS 2 robot".*

**Builds on:** reinforcement-learning 01 (MuJoCo model), microduck stage 02 (the robot).

## What to learn
Describe a robot in URDF/xacro, visualise it in RViz, simulate it (Gazebo or MuJoCo), and drive its joints through `ros2_control` with a hardware interface you write yourself. The same hardware interface later talks to real servos.

## Hands-on
1. Write the URDF of a two-wheel balance bot (the RL track's robot).
2. Write a `SystemInterface` plugin that fakes the hardware, then one that drives a real servo bus from the board.
3. Use `joint_trajectory_controller` to move a joint along a trajectory.

## Done when
You can explain every design choice in your solution to someone else, and
the result runs on the BeagleBone AI-64, not only in the container.

---
[← ROS 2 track](../README.md)
