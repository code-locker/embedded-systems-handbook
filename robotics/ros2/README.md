# ROS 2 — from the first node to a robot on the BeagleBone AI-64

Follows the DigiKey **Introduction to ROS** series by Shawn Hymel
([playlist](https://www.youtube.com/playlist?list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7),
12 videos, ~6 h, ROS 2 **Jazzy**), then goes past it to real-time, cameras,
simulation and navigation on the board.

## Folder layout (each part kept separate)

```
robotics/ros2/
├── README.md        this file: the order to follow
├── NN-topic/        one lesson per folder: what to watch, why, hands-on, board lab, recall card
├── ws/              YOUR colcon workspace (tracked): ws/src/<your packages>
├── videos.list      the playlist for scripts/fetch-videos.sh
├── videos/          git-ignored: downloaded videos for offline viewing
├── upstream.list    the course repo to clone
└── upstream/        git-ignored: ShawnHymel/introduction-to-ros, always latest, never edited
```

```bash
scripts/sync-upstream.sh robotics/ros2     # clone / fast-forward the course repo
```

**Offline videos.** `scripts/fetch-videos.sh robotics/ros2` downloads the whole
playlist (720p, English subtitles) into `videos/` here, named `NN - <title>.mp4`
in playlist order. The folder is git-ignored: the copies stay on your PC and
are never pushed. Each lesson also links its video on YouTube.

## How to work through a lesson

1. Watch the video(s) once without typing.
2. Rebuild the code **yourself** in `ws/src/` from the lesson's hands-on
   steps. Look at `upstream/` only to compare after you have something running.
3. Do the board lab on the BeagleBone AI-64.
4. Close everything and rewrite the core from memory; answer the self-test
   questions out loud (see [LEARNING_METHOD](../../docs/LEARNING_METHOD.md)).

## Lessons

| # | Lesson | Video |
|---|---|---|
| [00](00-what-is-ros2/README.md) | What ROS 2 is, and the development container | [Part 1](https://www.youtube.com/watch?v=mjrxf8EFSb8&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) |
| [01](01-cli-topics-and-services/README.md) | The ros2 command line: nodes, topics, services | [Part 2](https://www.youtube.com/watch?v=HTIcxrauU8U&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) |
| [02](02-pub-sub-python/README.md) | Publishers and subscribers in Python (rclpy) | [Part 3](https://www.youtube.com/watch?v=9_AahxDsV6I&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) |
| [03](03-pub-sub-cpp/README.md) | Publishers and subscribers in C++ (rclcpp) | [Part 4](https://www.youtube.com/watch?v=g4iY2EZ1KR8&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) |
| [04](04-services/README.md) | Services: request and response (Python and C++) | [Part 5](https://www.youtube.com/watch?v=lxg1QJw5FgM&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7), [Part 6](https://www.youtube.com/watch?v=zuwU5CKMXh4&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) |
| [05](05-custom-interfaces/README.md) | Custom messages and services | [Part 7](https://www.youtube.com/watch?v=INpG8IVW5ZA&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) |
| [06](06-parameters/README.md) | Parameters: configuring nodes | [Part 8](https://www.youtube.com/watch?v=-ThrYdw59G4&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) |
| [07](07-launch-files/README.md) | Launch files: starting a whole system | [Part 9](https://www.youtube.com/watch?v=pAdtyJJdk2A&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) |
| [08](08-tf2/README.md) | TF2: coordinate frames, broadcasters and listeners | [Part 10](https://www.youtube.com/watch?v=vhOcafj1otk&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7), [Part 11](https://www.youtube.com/watch?v=4bW7UxwGjl8&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) |
| [09](09-microcontrollers-micro-ros/README.md) | Talking to microcontrollers (micro-ROS) | [Part 12](https://www.youtube.com/watch?v=GIxoTWuxcXg&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) |
| [10](10-qos-executors-and-real-time/README.md) | QoS, executors and real-time on the board | beyond the series |
| [11](11-ros2-camera-pipeline/README.md) | A camera node: GStreamer to ROS 2 | beyond the series |
| [12](12-urdf-simulation-and-ros2-control/README.md) | URDF, simulation and ros2_control | beyond the series |
| [13](13-navigation-and-capstone/README.md) | Navigation (Nav2) and the ROS 2 capstone | beyond the series |

**Before this track:** DSA phases 1–2, Linux internals parts 0–2, and the
[embedded-linux](../../embedded-linux/README.md) user-space labs (for the board
exercises). See [MASTER_ROADMAP](../../docs/MASTER_ROADMAP.md).
