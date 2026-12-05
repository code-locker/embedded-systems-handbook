# ROS 2 · 01 — The ros2 command line: nodes, topics, services

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/ros2` once):
- [Part 2: Getting Started with ROS 2 Services and Topics](https://www.youtube.com/watch?v=HTIcxrauU8U&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/02-Introduction_to_ROS_Part_2_-_Getting_Started_with_ROS_2_Services_and_Topics_Final.mp4)

## Why this exists
Before writing a node you must be able to *see* a running system: which nodes exist, what they publish, at what rate, and which services they offer. The CLI is your debugger, oscilloscope and multimeter for ROS.

## Mental model
Treat `ros2` like `ip`/`ss` for robots: it lists the live graph.

```
 turtle_teleop_key ──/turtle1/cmd_vel (geometry_msgs/Twist)──► turtlesim
                                    turtlesim ──/turtle1/pose──► (anyone)
            /spawn, /kill, /clear  ◄── services offered by turtlesim
```

## Hands-on (on the PC, in the course container)
```bash
ros2 run turtlesim turtlesim_node &
ros2 run turtlesim turtle_teleop_key           # drive it
ros2 node list ; ros2 node info /turtlesim
ros2 topic list -t ; ros2 topic echo /turtle1/pose
ros2 topic hz /turtle1/pose ; ros2 topic bw /turtle1/pose
ros2 topic pub --rate 1 /turtle1/cmd_vel geometry_msgs/msg/Twist "{linear: {x: 2.0}, angular: {z: 1.8}}"
ros2 service list -t ; ros2 service call /spawn turtlesim/srv/Spawn "{x: 2, y: 2, theta: 0.0, name: 'turtle2'}"
ros2 interface show geometry_msgs/msg/Twist
rqt_graph                                       # the picture above, live
ros2 bag record -o drive /turtle1/cmd_vel ; ros2 bag play drive
```

## On the BeagleBone AI-64
Run `turtlesim_node` on the PC and publish `cmd_vel` from the board's container. Measure `ros2 topic hz` on both ends to see network jitter.

Keep board-side code as an application in the
[beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo
(`applications/<name>/`) when it needs drivers or cross-builds; keep ROS 2
packages in [`../ws/src/`](../ws/README.md) here.

## Exercises
1. Record a 20 s drive with `ros2 bag`, then replay it into a fresh turtlesim and compare the final pose.
2. Find the QoS of `/turtle1/pose` with `ros2 topic info -v`.
3. Spawn three turtles from a one-line shell loop over `ros2 service call`.

## Remember forever
```
ros2 node|topic|service|param|interface|bag
topic echo/hz/bw/pub; service call
rqt_graph = live graph
bag record/play = reproducible tests
```

## Self-test questions
1. How do you find the message type of a topic you have never seen?
2. What is the difference between `topic hz` and `topic bw`?
3. Why is `ros2 bag` the first tool to reach for when a bug is intermittent?

---
[← ROS 2 track](../README.md)
