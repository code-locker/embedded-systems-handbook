# RL · 07 — GPU training at scale

*Beyond the video series.*

The course trains on CPU. Robots like the microduck need thousands of parallel environments on a GPU.

- **Make the GPU work.** This PC's NVIDIA driver is not loaded (`nvidia-smi` fails). Install the driver that matches your card (`ubuntu-drivers autoinstall`, reboot), then check `nvidia-smi` and `python -c "import torch; print(torch.cuda.is_available())"`. For containers, install the NVIDIA Container Toolkit and use `docker run --gpus all`.
- **No suitable GPU?** Rent one (any cloud GPU VM with CUDA), or use the microduck's `--hf-jobs` flag to train on Hugging Face's machines.
- **GPU simulators.** MuJoCo Warp / MJX (what `microduck_rl` uses through mjlab), Isaac Lab. Learn why: the physics *and* the policy stay on the GPU, so there is no CPU↔GPU copy per step.
- **Practice:** port the balance bot env to MJX or mjlab and train with 4096 envs; compare samples per second and wall-clock time to reward with the CPU version. Then train the microduck walking policy ([microduck stage 05](../../microduck/learning/05-training.md)).
- **Tooling:** TensorBoard / Weights & Biases, seeds and config files for reproducibility, checkpointing, mixed precision, profiling with `nsys`.

## Exercises
1. Report samples per second for 1, 64, 1024 and 4096 parallel envs on CPU vs GPU.
2. Make a training run fully reproducible from a config file and a seed.
3. Train the microduck flat-ground velocity task and export the ONNX.

---
[← Reinforcement learning track](../README.md)
