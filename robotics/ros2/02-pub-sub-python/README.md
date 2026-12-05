# ROS 2 · 02 — Publishers and subscribers in Python (rclpy)

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/ros2` once):
- [Part 3: Nodes, Topics, Publishers, and Subscribers with Python](https://www.youtube.com/watch?v=9_AahxDsV6I&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/03-Introduction_to_ROS_Part_3_-_Nodes_Topics_Publishers_and_Subscribers_with_Python_DigiKey.mp4)

## Why this exists
Python is the fast way to prototype a node: glue logic, test publishers, data logging, ML inference.

## Mental model
A node is an object that owns publishers, subscriptions and timers. `rclpy.spin()` is an **event loop**: it waits on all of them and runs the callback of whichever is ready — the same idea as `epoll` in [linux-internals 13](../../../linux/internals/13-signals-eventfd-and-epoll/README.md).

```
 Timer(0.5 s) ─► cb: publish(String) ──► /my_topic ──► Subscription cb: log
           ▲                                   executor.spin() waits on both
```

## Hands-on (on the PC, in the course container)
Create your own package in `robotics/ros2/ws/src/` (the solution is in `upstream/introduction-to-ros/workspace/src/my_py_pkg`, read it only after trying):
```bash
cd /config/workspace/src
ros2 pkg create --build-type ament_python my_py_pkg --dependencies rclpy std_msgs
# write my_py_pkg/minimal_publisher.py and minimal_subscriber.py, add entry_points in setup.py
cd .. && colcon build --symlink-install && source install/setup.bash
ros2 run my_py_pkg minimal_publisher & ros2 run my_py_pkg minimal_subscriber
```
Write the publisher with a `create_timer` callback, the subscriber with a `create_subscription` callback, and shut down cleanly on Ctrl-C (`try/finally: node.destroy_node(); rclpy.shutdown()`).

## On the BeagleBone AI-64
Publish the AI-64's CPU temperature (`/sys/class/thermal/thermal_zone*/temp`) as `sensor_msgs/Temperature` at 1 Hz from a node running in the board's container, and plot it on the PC with `rqt_plot`.

Keep board-side code as an application in the
[beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo
(`applications/<name>/`) when it needs drivers or cross-builds; keep ROS 2
packages in [`../ws/src/`](../ws/README.md) here.

## Exercises
1. Add a counter to the message and make the subscriber detect dropped messages.
2. Change the publisher QoS to `BEST_EFFORT` and the subscriber to `RELIABLE`. What happens and why?
3. Publish at 1 kHz and measure the real rate with `ros2 topic hz`. Where does Python top out?

## Remember forever
```
class N(Node): super().__init__('name')
self.create_publisher(Type, 'topic', qos_depth)
self.create_subscription(Type, 'topic', cb, depth)
self.create_timer(period, cb)
rclpy.init(); rclpy.spin(node); rclpy.shutdown()
colcon build --symlink-install; source install/setup.bash
```

## Self-test questions
1. What does `spin()` do while no message arrives?
2. Why does `--symlink-install` matter for Python packages?
3. When do incompatible QoS settings stop a subscriber from receiving?

---
[← ROS 2 track](../README.md)
