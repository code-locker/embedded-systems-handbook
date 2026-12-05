# RL · 03 — Deploy the policy to the real robot (sim-to-real)

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/reinforcement-learning` once):
- [Part 3: Deploy AI Agent to Real Robot (Sim-to-Real)](https://www.youtube.com/watch?v=fxOGWDcZCX4&list=PLYExBrZNJeQg) · [▶ local copy](../videos/03-Reinforcement_Learning_for_Robotics_Part_3_-_Deploy_AI_Agent_to_Real_Robot_Sim-to-Real_DigiKey.mp4)

## Why this exists
A policy is only useful on hardware. Deployment means exporting the network, running it at the control rate on a small CPU, and feeding it observations that match the simulator's exactly.

## Hands-on
Follow `upstream/reinforcement-learning-for-robotics/workspace/software/03-sim-to-real/`: sensor test, IMU calibration, static inference test, then the full `balance_bot` firmware. The actor is exported to ONNX and turned into plain C by `software/rl/onnx_actor_to_c.py`, so it runs on the ESP32 with no runtime at all.

Make the link to the rest of this handbook: the generated C is just matrix-vector products and activations — check it against your [DSA](../../../dsa/README.md) intuition for cost (count the multiply-adds per step) and make sure it fits the loop period.

## Exercises
1. Measure inference time per step on the MCU and compare with the control period.
2. Feed the same recorded observations to Python and to the C actor; assert the outputs match to 1e-5.
3. List every difference between the sim observation and the real one (units, sign, offsets, delay).

## Remember forever
```
export actor only (no critic) → ONNX → C or onnxruntime
the observation pipeline must match training bit for bit
calibrate sensors; check signs and units first
test offline with recorded data before closing the loop
```

---
[← Reinforcement learning track](../README.md)
