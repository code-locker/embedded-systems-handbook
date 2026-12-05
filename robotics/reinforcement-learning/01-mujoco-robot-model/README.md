# RL · 01 — Import a robot CAD model into MuJoCo

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/reinforcement-learning` once):
- [Part 1: Import a Robot CAD Model into MuJoCo](https://www.youtube.com/watch?v=kGish1q_WC8&list=PLYExBrZNJeQg) · [▶ local copy](../videos/01-Reinforcement_Learning_for_Robotics_Part_1_-_Import_a_Robot_CAD_Model_into_MuJoCo_DigiKey.mp4)

## Why this exists
The policy only ever learns the simulator. If masses, inertias, joint limits and actuator models are wrong, the policy is wrong on the real robot.

## Hands-on
Follow the video with `upstream/reinforcement-learning-for-robotics/workspace/mechanical/FreeCAD/bala2-fire` (the M5Stack BALA2 balance bot) and `upstream/reinforcement-learning-for-robotics/workspace/software/01-test-model-in-mujoco/`:

- export meshes from CAD, write the MJCF (`<body>`, `<joint>`, `<geom>`, `<inertial>`, `<actuator>`), check mass and inertia against the real part;
- step the model in Python (`mujoco.MjModel` / `MjData` / `mj_step`) and view it;
- close the loop with a hand-written PID that balances the bot (`solution_simple_pid.ipynb`) — your baseline before any learning.

Run the course container (`docker build -t rl-robotics -f Dockerfile.cpu .` in the upstream folder), mounting **your** copy of the notebooks from [`../work/`](../work/README.md).

## Exercises
1. Change the wheel friction and the motor gear ratio and see what breaks the PID.
2. Plot the PID's tilt angle over 10 s; this curve is what the RL policy must beat.
3. Compare the CAD mass with the scale weight of your robot and correct the model.

## Remember forever
```
MJCF: worldbody → body → joint/geom/inertial; actuator; sensor
MjModel (constant) vs MjData (state); mj_step advances dt
validate inertia + friction + actuator limits before training
a PID baseline tells you whether RL is worth it
```

---
[← Reinforcement learning track](../README.md)
