# ROS 2 · 13 — Navigation (Nav2) and the ROS 2 capstone

*Beyond the video series: this is what takes you from "I followed the course" to "I can build and debug a ROS 2 robot".*

**Builds on:** everything above.

## What to learn
Run Nav2 with SLAM in simulation, then build the capstone: a small wheeled robot (or the balance bot) on the BeagleBone AI-64 with a micro-ROS motor controller, IMU, camera node, TF tree, launch files and a bag-based regression test.

## Hands-on
1. Map a simulated room with slam_toolbox and navigate to a goal.
2. Capstone: teleop + camera stream + IMU + TF from the real board.
3. Write a launch test (`launch_testing`) that fails if a topic rate drops.

## Done when
You can explain every design choice in your solution to someone else, and
the result runs on the BeagleBone AI-64, not only in the container.

---
[← ROS 2 track](../README.md)
