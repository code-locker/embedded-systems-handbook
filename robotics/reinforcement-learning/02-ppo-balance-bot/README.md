# RL · 02 — Train a balance bot with PPO

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/reinforcement-learning` once):
- [Part 2: Train a Balance Bot with PPO](https://www.youtube.com/watch?v=zsdceSTRBl4&list=PLYExBrZNJeQg) · [▶ local copy](../videos/02-Reinforcement_Learning_for_Robotics_Part_2_-_Train_a_Balance_Bot_with_PPO_DigiKey.mp4)

## Why this exists
This is the core loop: wrap the simulator in an environment, define observation, action and reward, and let PPO find a controller.

## Hands-on
Rebuild `upstream/reinforcement-learning-for-robotics/workspace/software/02-balance-bot-with-ppo/balance_bot_env.py` as a Gymnasium env yourself (observation, action scaling, reward, termination, reset noise), then train with the course PPO trainer (`software/rl/ppo_trainer.py`) and with Stable-Baselines3, and compare. Use vectorised environments (`env_test_vec.ipynb`) and TensorBoard (port 6006). Try the curriculum notebook last.

## Exercises
1. Remove one observation (e.g. wheel velocity) and explain the effect on learning.
2. Add an action-rate penalty and show smoother wheel commands.
3. Write down the reward terms and their weights; justify each one.

## Remember forever
```
env: reset() → obs; step(a) → obs, r, terminated, truncated, info
normalise observations; scale actions to actuator limits
reward = task + regularisers (energy, smoothness)
N parallel envs → more samples per second
watch episode length and reward in TensorBoard, not just the final number
```

---
[← Reinforcement learning track](../README.md)
