# ROS 2 · 05 — Custom messages and services

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/ros2` once):
- [Part 7: Custom Interfaces](https://www.youtube.com/watch?v=INpG8IVW5ZA&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/07-Introduction_to_ROS_Part_7_-_Custom_Interfaces_DigiKey.mp4)

## Why this exists
Real robots need their own data types: a sensor packet, a motor command with limits, a calibration request.

## Mental model
`.msg`/`.srv` files are an **IDL**: `rosidl` generates C, C++ and Python code from them at build time. Interfaces live in their own `ament_cmake` package so both Python and C++ nodes can depend on it.

```
 my_interfaces/msg/Accel.msg ──rosidl──► my_interfaces/msg/accel.hpp + Python class
```

## Hands-on (on the PC, in the course container)
Create `my_interfaces` with `msg/Accel.msg` (x, y, z floats + header) and `srv/TriggerPoints.srv`, wire `rosidl_generate_interfaces()` in CMake, and use them from one Python and one C++ node (reference: `upstream/introduction-to-ros/workspace/src/my_interfaces`, `my_cpp_pkg/src/acc_subscriber.cpp`, `trigger_points_client.cpp`).

## On the BeagleBone AI-64
Read an I2C accelerometer on the board (from the [embedded-linux user-space I2C lab](../../../linux/embedded-linux-step-by-step-using-beaglebone-black/09-userspace-i2c-mpu6050-eeprom-spi-uart/README.md)) and publish it as your `Accel` message at 100 Hz.

Keep board-side code as an application in the
[beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo
(`applications/<name>/`) when it needs drivers or cross-builds; keep ROS 2
packages in [`../ws/src/`](../ws/README.md) here.

## Exercises
1. Add a field to the message and observe what breaks in an old bag file.
2. Use `std_msgs/Header` with a timestamp and a frame id, and explain why every sensor message should carry both.
3. Design a message for the microduck's 61-float observation. What would you name the fields?

## Remember forever
```
interfaces in their own ament_cmake package
rosidl_generate_interfaces(${PROJECT_NAME} "msg/X.msg" "srv/Y.srv")
package.xml: rosidl_default_generators / rosidl_interface_packages
every sensor msg: Header (stamp + frame_id)
```

## Self-test questions
1. Why must interface packages be ament_cmake even for Python users?
2. What does changing a message definition do to recorded bags?
3. Where does the generated C++ header live after `colcon build`?

---
[← ROS 2 track](../README.md)
