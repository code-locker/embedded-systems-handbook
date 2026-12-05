# RL · 06 — AI-powered RC balance bot (capstone)

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/reinforcement-learning` once):
- [Part 6: AI-Powered RC Balance Bot](https://www.youtube.com/watch?v=0VQMQIoELYc&list=PLYExBrZNJeQg) · [▶ local copy](../videos/06-Reinforcement_Learning_for_Robotics_Part_6_-_AI-Powered_RC_Balance_Bot_DigiKey.mp4)

## Why this exists
Put it together: a radio-controlled robot driven by a learned policy, tested end to end.

## Hands-on
Follow `upstream/reinforcement-learning-for-robotics/workspace/software/06-remote-control/` (thumbstick test, RC test, RC firmware). Then extend it with this handbook: bridge the robot to ROS 2 through micro-ROS ([ros2 09](../../ros2/09-microcontrollers-micro-ros/README.md)) and log commands and tilt to a bag file from the BeagleBone AI-64.

## Exercises
1. Record a 2-minute drive to a ROS 2 bag and compute tracking error offline.
2. Add a safety layer that cuts the motors beyond a tilt limit, independent of the policy.
3. Write a one-page post-mortem of every sim-to-real problem you hit.

## Remember forever
```
policy + safety layer + operator input
log everything; analyse offline
the safety layer never depends on the network
```

---
[← Reinforcement learning track](../README.md)
