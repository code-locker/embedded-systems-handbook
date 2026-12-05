# RL · 05 — Adding commands to the agent

**Watch first:**
- [Part 5: Adding Commands to the Agent](https://www.youtube.com/watch?v=Ia0tEEp-rfU&list=PLYExBrZNJeQg)

## Why this exists
A balancing robot that cannot be told where to go is a demo. Command conditioning adds a target (velocity, turn rate) to the observation and the reward, so one policy follows commands.

## Hands-on
Rebuild `upstream/reinforcement-learning-for-robotics/workspace/software/05-command-conditioning/balance_bot_env_cmd.py`: sample commands per episode, add them to the observation, reward tracking error. This is exactly how the microduck's walking policy follows joystick velocity commands.

## Exercises
1. Plot commanded vs achieved velocity for a step command.
2. Change the command sampling distribution and show the effect on rarely-seen commands.
3. Compare against the PID + outer-loop velocity controller from lesson 01.

## Remember forever
```
obs += command; reward += tracking(cmd, achieved)
sample commands so every region is trained
same policy, many behaviours
```

---
[← Reinforcement learning track](../README.md)
