# ROS 2 · 08 — TF2: coordinate frames, broadcasters and listeners

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/ros2` once):
- [Part 10: Getting Started with TF2 and Turtlesim](https://www.youtube.com/watch?v=vhOcafj1otk&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/10-Introduction_to_ROS_Part_10_-_Getting_Started_with_TF2_and_Turtlesim_DigiKey.mp4)
- [Part 11: TF2 Broadcasters and Listeners](https://www.youtube.com/watch?v=4bW7UxwGjl8&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/11-Introduction_to_ROS_Part_11_-_TF2_Broadcasters_and_Listeners_Digikey.mp4)

## Why this exists
Every sensor sees the world from its own frame. TF2 keeps a time-stamped tree of transforms so you can ask "where is the camera's detection in the map frame, at the time the image was taken?"

## Mental model
TF2 is a **tree of frames**, each edge a time-stamped rigid transform (translation + quaternion). Static edges (`/tf_static`) are set once; dynamic ones (`/tf`) are streamed. A listener buffers the recent past and interpolates.

```
 map ─► odom ─► base_link ─► imu_link
                         └─► camera_link ─► camera_optical
```
This is the same quaternion maths as the microduck's projected gravity ([microduck exercise 01](../../microduck/learning/exercises/ex01_gravity.py)).

## Hands-on (on the PC, in the course container)
Rebuild the turtle-follower demo: a pose broadcaster for each turtle, a spawner, and a follower that looks up `turtle2 → turtle1` and drives toward it (reference: `upstream/introduction-to-ros/workspace/src/turtle_train_pkg` and `turtle_train_cpp`). Then `ros2 run tf2_tools view_frames` and `ros2 run tf2_ros tf2_echo turtle2 turtle1`.

## On the BeagleBone AI-64
Publish a static transform `base_link → imu_link` for the board's mounted IMU and orient the accelerometer data into `base_link` with `tf2::doTransform`.

Keep board-side code as an application in the
[beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo
(`applications/<name>/`) when it needs drivers or cross-builds; keep ROS 2
packages in [`../ws/src/`](../ws/README.md) here.

## Exercises
1. Introduce a 200 ms delay in the follower's lookup and explain the `ExtrapolationException`.
2. Look up a transform 'at time t' versus 'latest'. When does each matter?
3. Write a URDF for a two-link arm and let `robot_state_publisher` broadcast its frames.

## Remember forever
```
frames form a tree; one parent per frame
/tf_static once, /tf streaming
StaticTransformBroadcaster / TransformBroadcaster
Buffer + TransformListener; lookup_transform(target, source, time)
REP-103 axes (x fwd, y left, z up), REP-105 frames (map, odom, base_link)
```

## Self-test questions
1. Why is TF a tree and not a graph?
2. What is the difference between `map` and `odom`?
3. Why does a lookup need a timestamp?

---
[← ROS 2 track](../README.md)
