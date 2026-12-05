# Microduck — learn a real robot end to end

[Microduck](https://pollen-robotics.com/microduck/) is Pollen Robotics' tiny
open-source biped duck: a Rust daemon stack on the robot
([pollen-robotics/microduck](https://github.com/pollen-robotics/microduck))
and a MuJoCo + PPO training stack on a GPU
([pollen-robotics/microduck_rl](https://github.com/pollen-robotics/microduck_rl)).
It is the place where everything else in this handbook meets: C/C++ and Rust,
Linux processes and IPC, real-time loops, drivers, GStreamer camera streaming,
reinforcement learning and sim-to-real.

## Folder layout: the course and the upstream code are kept apart

```
robotics/microduck/
├── README.md          this file
├── learning/          THE COURSE (tracked, yours): stages 00–10, exercises/, notes/
├── upstream.list      which repos to clone
└── upstream/          git-ignored, never edited, always the LATEST upstream:
    ├── microduck/         pollen-robotics/microduck      (robot software, Rust)
    └── microduck_rl/      pollen-robotics/microduck_rl   (training, Python)
```

```bash
scripts/sync-upstream.sh robotics/microduck    # run before each study session
```

The script clones on first use and fast-forwards afterwards. It refuses to
update a checkout that has local changes, so `upstream/` stays pristine.

**Where your changes go**

| Change | Where |
|---|---|
| notes, exercises, small experiments | `learning/` here (tracked in this handbook) |
| a change to the microduck code itself (to run on the robot or to PR upstream) | a branch on your fork [code-locker/microduck](https://github.com/code-locker/microduck), in a separate clone, **not** in `upstream/` |

## Start here

**[learning/README.md](learning/README.md)** — the stage-by-stage path:
setup → foundations → the robot → control → RL → training → codebase tour →
simulation → real robot → make it yours → new actions.

## Prerequisites from the rest of the handbook

| Microduck stage | Do first |
|---|---|
| 1 Foundations | DSA phases 1–2; Linux internals parts 0–2 |
| 3 Control | [RL 01](../reinforcement-learning/01-mujoco-robot-model/README.md) (PID baseline) |
| 4 RL | [RL 00–04](../reinforcement-learning/README.md) |
| 5 Training | [RL 07 GPU training](../reinforcement-learning/07-gpu-training/README.md) |
| 6 Codebase tour | Linux internals 09–13 (IPC, epoll), GStreamer 00–06 (mediad) |
| 8 Real robot | [embedded-linux](../../linux/embedded-linux-step-by-step-using-beaglebone-black/README.md) labs; [RL 08 deploy](../reinforcement-learning/08-deploy-to-product/README.md) |
