# RL · 00 — RL foundations: MDPs, policies, PPO from scratch

**Watch first:**
- No video: reading and exercises.

## Why this exists
Before a robot learns, you need the vocabulary and the maths: state, action, reward, return, policy, value, advantage, and why PPO is the default for robots.

## Hands-on
Read these in order (they live in the microduck learning path and are shared, not copied):

1. [microduck 04a — How RL works, beginner's explanation](../../microduck/learning/04a-rl-explained.md)
2. [microduck 04 — Reinforcement learning](../../microduck/learning/04-reinforcement-learning.md) (MDP, reward design, PPO, GAE, sim2real)
3. Run and modify [exercise 05: PPO from scratch with domain randomisation](../../microduck/learning/exercises/ex05_ppo_from_scratch.py)

Then, from nothing, write a REINFORCE agent for CartPole (Gymnasium) in under 100 lines of PyTorch, then add a value baseline, then the PPO clipped loss. Plot learning curves for all three on the same axes.

## Exercises
1. Explain the PPO clip term with a numeric example where the ratio is 1.5 and the advantage is negative.
2. Show the effect of the discount γ = 0.9 vs 0.99 on CartPole.
3. Implement GAE(λ) and show λ = 0 and λ = 1 as special cases.

## Remember forever
```
MDP: (S, A, P, R, γ); policy π(a|s); return G = Σ γ^t r_t
V(s) = E[G | s]; advantage A = Q - V (estimate with GAE)
PPO: maximise min(r·A, clip(r, 1±ε)·A), r = π_new/π_old
on-policy: collect → update a few epochs → discard
reward shaping is design; observation design is half the work
```

---
[← Reinforcement learning track](../README.md)
