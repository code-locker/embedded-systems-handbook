# Robotics

Three separate tracks, each in its own folder, each with its own upstream repo
cloned into a git-ignored `upstream/` folder by `scripts/sync-upstream.sh`:

| Track | What | Upstream it studies |
|---|---|---|
| [ros2/](ros2/README.md) | ROS 2 from the first node to real-time, cameras, simulation and navigation on the BeagleBone AI-64 | DigiKey *Introduction to ROS* (ShawnHymel/introduction-to-ros) |
| [reinforcement-learning/](reinforcement-learning/README.md) | MuJoCo, PPO, sim-to-real, domain randomisation, GPU training, deploying a policy | DigiKey *Reinforcement Learning for Robotics* (ShawnHymel/reinforcement-learning-for-robotics) |
| [microduck/](microduck/README.md) | A complete open-source robot: Rust daemons, RL training, sim, real hardware | pollen-robotics/microduck + microduck_rl |

Order: **ros2 → reinforcement-learning → microduck** (RL can start in
parallel with ROS 2 lesson 05). See [docs/MASTER_ROADMAP.md](../docs/MASTER_ROADMAP.md).

```bash
scripts/sync-upstream.sh --all     # fetch the latest of every upstream repo
```
