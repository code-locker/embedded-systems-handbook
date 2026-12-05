# Reinforcement learning for robots — simulation, GPU training, real hardware

Follows the DigiKey **Reinforcement Learning for Robotics** series by Shawn
Hymel ([playlist](https://www.youtube.com/playlist?list=PLYExBrZNJeQg), 6
videos, ~3.5 h): a BALA2 balance bot modelled in MuJoCo, trained with PPO,
deployed to its ESP32, made robust with domain randomisation, and driven by
remote control. Lessons 07–08 go past the series to GPU-scale training and to
shipping a learned controller in a product. The microduck is the large-scale
application of the same ideas ([../microduck](../microduck/README.md)).

## Folder layout (each part kept separate)

```
robotics/reinforcement-learning/
├── README.md        this file
├── NN-topic/        one lesson per folder
├── work/            YOUR notebooks, envs and firmware (tracked)
├── videos.list      the playlist for scripts/fetch-videos.sh
├── videos/          git-ignored: downloaded videos for offline viewing
├── upstream.list    the course repo to clone
└── upstream/        git-ignored: ShawnHymel/reinforcement-learning-for-robotics, latest, never edited
```

```bash
scripts/sync-upstream.sh robotics/reinforcement-learning
```

**Offline videos.** `scripts/fetch-videos.sh robotics/reinforcement-learning` downloads the whole
playlist (720p, English subtitles) into `videos/` here, named `NN - <title>.mp4`
in playlist order. The folder is git-ignored: the copies stay on your PC and
are never pushed. Each lesson also links its video on YouTube.

## Lessons

| # | Lesson | Video (YouTube) | Local copy |
|---|---|---|---|
| [00](00-rl-foundations/README.md) | RL foundations: MDPs, policies, PPO from scratch | reading + exercises | — |
| [01](01-mujoco-robot-model/README.md) | Import a robot CAD model into MuJoCo | [Part 1](https://www.youtube.com/watch?v=kGish1q_WC8&list=PLYExBrZNJeQg) | [▶ 01](videos/01-Reinforcement_Learning_for_Robotics_Part_1_-_Import_a_Robot_CAD_Model_into_MuJoCo_DigiKey.mp4) |
| [02](02-ppo-balance-bot/README.md) | Train a balance bot with PPO | [Part 2](https://www.youtube.com/watch?v=zsdceSTRBl4&list=PLYExBrZNJeQg) | [▶ 02](videos/02-Reinforcement_Learning_for_Robotics_Part_2_-_Train_a_Balance_Bot_with_PPO_DigiKey.mp4) |
| [03](03-sim-to-real/README.md) | Deploy the policy to the real robot (sim-to-real) | [Part 3](https://www.youtube.com/watch?v=fxOGWDcZCX4&list=PLYExBrZNJeQg) | [▶ 03](videos/03-Reinforcement_Learning_for_Robotics_Part_3_-_Deploy_AI_Agent_to_Real_Robot_Sim-to-Real_DigiKey.mp4) |
| [04](04-domain-randomization/README.md) | Domain randomisation | [Part 4](https://www.youtube.com/watch?v=k5y5IcACBkk&list=PLYExBrZNJeQg) | [▶ 04](videos/04-Reinforcement_Learning_for_Robotics_Part_4_-_Domain_Randomization_DigiKey.mp4) |
| [05](05-command-conditioning/README.md) | Adding commands to the agent | [Part 5](https://www.youtube.com/watch?v=Ia0tEEp-rfU&list=PLYExBrZNJeQg) | [▶ 05](videos/05-Reinforcement_Learning_for_Robotics_Part_5_-_Adding_Commands_to_the_Agent_DigiKey.mp4) |
| [06](06-rc-balance-bot-capstone/README.md) | AI-powered RC balance bot (capstone) | [Part 6](https://www.youtube.com/watch?v=0VQMQIoELYc&list=PLYExBrZNJeQg) | [▶ 06](videos/06-Reinforcement_Learning_for_Robotics_Part_6_-_AI-Powered_RC_Balance_Bot_DigiKey.mp4) |
| [07](07-gpu-training/README.md) | GPU training at scale | beyond the series | — |
| [08](08-deploy-to-product/README.md) | From a trained policy to a product | beyond the series | — |

**Before this track:** Python + NumPy, the linear algebra and probability in
[microduck stage 01](../microduck/learning/01-foundations.md), and ROS 2
lessons 00–09 if you want the ROS bridge in lesson 06.

**Hardware:** the course robot is the M5Stack BALA2 Fire (ESP32). Any
two-wheel balance bot with an IMU and encoders works if you rebuild the MJCF.
GPU training (lesson 07) needs a working NVIDIA GPU or a rented one.
