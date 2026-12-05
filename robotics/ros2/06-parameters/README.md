# ROS 2 · 06 — Parameters: configuring nodes

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/ros2` once):
- [Part 8: Using Parameters to Configure ROS 2 Nodes](https://www.youtube.com/watch?v=-ThrYdw59G4&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/08-Introduction_to_ROS_Part_8_-_Using_Parameters_to_Configure_ROS_2_Nodes_DigiKey.mp4)

## Why this exists
Rates, gains, topic names and device paths change between robots. Parameters let the same binary run everywhere, configured from YAML or at runtime.

## Mental model
Each node owns a typed key-value store. Parameters are declared with defaults, overridden from the command line or YAML, and can be changed live; a **parameter callback** validates changes and rejects bad ones.

```
 ros2 run pkg node --ros-args --params-file robot.yaml -p rate_hz:=50.0
```

## Hands-on (on the PC, in the course container)
Write `publisher_with_params` (reference: `upstream/introduction-to-ros/workspace/src/my_cpp_pkg/src/publisher_with_params.cpp`): declare `message` and `period_s`, apply changes in an `add_on_set_parameters_callback` that rejects `period_s <= 0`, and recreate the timer when the period changes.

## On the BeagleBone AI-64
Make the LED service from lesson 04 take the LED name as a parameter, and load per-board YAML.

Keep board-side code as an application in the
[beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo
(`applications/<name>/`) when it needs drivers or cross-builds; keep ROS 2
packages in [`../ws/src/`](../ws/README.md) here.

## Exercises
1. Use `ros2 param dump` to save a node's config and reload it with `--params-file`.
2. Reject an invalid value and show the error the CLI prints.
3. Read-only parameters: make `device_path` immutable after start.

## Remember forever
```
declare_parameter(name, default)
get_parameter(name).value
add_on_set_parameters_callback → SetParametersResult(successful=...)
--ros-args -p k:=v / --params-file f.yaml
ros2 param list|get|set|dump
```

## Self-test questions
1. Why declare parameters instead of reading undeclared ones?
2. How do you make a running timer pick up a new period?
3. Where should robot-specific config live: code, YAML, or launch file?

---
[← ROS 2 track](../README.md)
