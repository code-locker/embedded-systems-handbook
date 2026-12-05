# ROS 2 · 07 — Launch files: starting a whole system

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/ros2` once):
- [Part 9: Launch Files](https://www.youtube.com/watch?v=pAdtyJJdk2A&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/09-Introduction_to_ROS_Part_9_-_Launch_Files_DigiKey.mp4)

## Why this exists
A robot is ten or more nodes with parameters, remappings and namespaces. A launch file starts them together, reproducibly.

## Mental model
A Python launch file returns a `LaunchDescription`: a list of actions (nodes, includes, arguments, groups). Namespaces and remappings let you run two copies of the same node without topic collisions.

## Hands-on (on the PC, in the course container)
Write a `my_bringup` package with a launch file that starts the publisher and subscriber with a YAML config, a namespace, and a remapped topic (reference: `upstream/introduction-to-ros/workspace/src/my_bringup/launch/`). Add a `DeclareLaunchArgument` for the rate.

## On the BeagleBone AI-64
Write one launch file that starts the temperature, LED and accelerometer nodes on the board, and use a `--ros-args --log-level` argument to change verbosity.

Keep board-side code as an application in the
[beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo
(`applications/<name>/`) when it needs drivers or cross-builds; keep ROS 2
packages in [`../ws/src/`](../ws/README.md) here.

## Exercises
1. Launch two turtlesims in separate namespaces, both driven by one teleop via remapping.
2. Use `respawn=True` and kill a node: it comes back.
3. Use an event handler to start node B only after node A has started.

## Remember forever
```
generate_launch_description() → LaunchDescription([...])
Node(package, executable, name, namespace, parameters=[yaml], remappings=[(a,b)])
DeclareLaunchArgument + LaunchConfiguration
IncludeLaunchDescription for composition
ros2 launch pkg file.launch.py arg:=value
```

## Self-test questions
1. How do namespaces and remappings differ?
2. Why put launch files in a separate bringup package?
3. What does `respawn` hide that you would rather see during development?

---
[← ROS 2 track](../README.md)
