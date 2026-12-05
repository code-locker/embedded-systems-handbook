# RL · 04 — Domain randomisation

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/reinforcement-learning` once):
- [Part 4: Domain Randomization](https://www.youtube.com/watch?v=k5y5IcACBkk&list=PLYExBrZNJeQg) · [▶ local copy](../videos/04-Reinforcement_Learning_for_Robotics_Part_4_-_Domain_Randomization_DigiKey.mp4)

## Why this exists
The simulator is never exactly the robot. Randomising mass, friction, motor strength, sensor noise and latency during training makes the policy robust to the gap.

## Hands-on
Rebuild `upstream/reinforcement-learning-for-robotics/workspace/software/04-domain-randomization/balance_bot_env_dr.py`: which parameters are randomised, over what ranges, per episode or per step. Retrain and redeploy. The microduck does the same thing at scale (see [microduck stage 05](../../microduck/learning/05-training.md)).

## Exercises
1. Train with and without randomisation and test both on a sim with +20% mass.
2. Add 1-2 control-step action latency to the sim; see how badly the non-DR policy fails.
3. Find the smallest DR range that still transfers to your robot.

## Remember forever
```
randomise what you cannot measure well: friction, mass, motor gain, latency, noise
too wide → slow/conservative policy; too narrow → no transfer
latency and noise are the most common missing randomisations
```

---
[← Reinforcement learning track](../README.md)
