# ROS 2 · 03 — Publishers and subscribers in C++ (rclcpp)

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/ros2` once):
- [Part 4: Nodes, Topics, Publishers, and Subscribers with C++](https://www.youtube.com/watch?v=g4iY2EZ1KR8&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/04-Intro_to_ROS_Part_4_-_Nodes_Topics_Publishers_and_Subscribers_with_C++_DigiKey.mp4)

## Why this exists
Drivers, control loops and anything with a deadline are written in C++: no GIL, predictable latency, zero-copy options. This is where your C++ and Linux internals tracks pay off.

## Mental model
Same graph, different language. Ownership is explicit: nodes live in `std::shared_ptr`, messages can be passed as `std::unique_ptr` so an intra-process publish **moves** the buffer instead of copying it (compare [GStreamer 13 zero-copy](../../../gstreamer/13-performance-zero-copy/README.md)).

```
 rclcpp::Node ── create_wall_timer(500ms) ──► publish(std::make_unique<String>())
              └─ create_subscription<String>("topic", 10, lambda)
```

## Hands-on (on the PC, in the course container)
```bash
ros2 pkg create --build-type ament_cmake my_cpp_pkg --dependencies rclcpp std_msgs
# src/minimal_publisher.cpp, src/minimal_subscriber.cpp
# CMakeLists.txt: add_executable + ament_target_dependencies + install(TARGETS ...)
colcon build --packages-select my_cpp_pkg && source install/setup.bash
```
Compare with `upstream/introduction-to-ros/workspace/src/my_cpp_pkg/src/` after writing your own. Then rebuild with `--cmake-args -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined"` and run both nodes: they must be clean, exactly like the DSA programs.

## On the BeagleBone AI-64
Cross-compile is painful for ROS 2; build **on the board** inside the arm64 container (`colcon build` works natively on the Cortex-A72). Then measure end-to-end latency between two C++ nodes on the board using a timestamp in the message, first as two processes, then as composable nodes in one process with `use_intra_process_comms(true)`.

Keep board-side code as an application in the
[beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo
(`applications/<name>/`) when it needs drivers or cross-builds; keep ROS 2
packages in [`../ws/src/`](../ws/README.md) here.

## Exercises
1. Write a latency probe: publisher stamps `now()`, subscriber logs `now() - stamp` percentiles every second.
2. Repeat on the board with `SCHED_FIFO` (`chrt -f 80`) and with a stress load (`stress-ng --cpu 2`). Compare with [linux-internals 15](../../../linux/internals/15-scheduling-and-real-time/README.md).
3. Turn the two nodes into components and load them into one `component_container`.

## Remember forever
```
class N : public rclcpp::Node
create_publisher<T>(topic, qos); create_subscription<T>(topic, qos, cb)
create_wall_timer(500ms, cb)
rclcpp::spin(std::make_shared<N>())
unique_ptr publish + intra-process = zero copy
ament_cmake: add_executable, ament_target_dependencies, install
```

## Self-test questions
1. Why can publishing a `unique_ptr` avoid a copy?
2. What is a composable node and why does it lower latency?
3. Which executor runs callbacks in parallel, and what does that mean for your locking?

---
[← ROS 2 track](../README.md)
