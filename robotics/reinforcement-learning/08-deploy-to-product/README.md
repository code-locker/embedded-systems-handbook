# RL · 08 — From a trained policy to a product

*Beyond the video series.*

What it takes to ship a learned controller, using the microduck as the reference design:

- **Export and versioning:** ONNX with a manifest (observation layout, scaling, control rate, training commit) — see the microduck `docs/policy-manifest.md` in `../microduck/upstream/microduck/`.
- **Inference on the BeagleBone AI-64:** ONNX Runtime C++ on the Cortex-A72 first; then TI's TIDL on the C7x/MMA accelerator. Measure latency and jitter under load on the PREEMPT_RT kernel.
- **The control loop:** a real-time thread at a fixed rate, lock-free handoff to the rest of the system ([dsa 07 SPSC ring](../../../dsa/07-stacks-and-queues/README.md)), watchdog, and a safety layer that never depends on the policy.
- **Integration:** ROS 2 node or plain daemon; logging and bags for field debugging.
- **Updates in the field:** signed, atomic, rollback-able updates (study microduck's `updater` and `docs/design/updater-design.md`).
- **Testing:** golden-observation regression tests; sim-in-the-loop CI; hardware-in-the-loop on the board.

## Exercises
1. Run a policy with ONNX Runtime C++ on the AI-64 at 50 Hz under `SCHED_FIFO`; report p50/p99/max latency.
2. Write a golden test: recorded observations → expected actions, run in CI.
3. Design (on paper) the update and rollback flow for policies on your robot.

---
[← Reinforcement learning track](../README.md)
