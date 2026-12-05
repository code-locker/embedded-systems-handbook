# ROS 2 · 11 — A camera node: GStreamer to ROS 2

*Beyond the video series: this is what takes you from "I followed the course" to "I can build and debug a ROS 2 robot".*

**Builds on:** gstreamer 06 (appsrc/appsink), gstreamer 13 (zero-copy), gstreamer 14 (TDA4VM).

## What to learn
Join two tracks: a C++ node that runs a GStreamer pipeline (`v4l2src` or `videotestsrc` → `appsink`) and publishes `sensor_msgs/Image` + `CameraInfo`, with zero-copy loaned messages where the RMW supports them. On the board, use the TDA4VM hardware encoder and publish compressed images.

## Hands-on
1. Publish 640x480 at 30 fps and measure CPU on the board.
2. Add an `image_transport` compressed topic.
3. Compare latency of raw vs compressed over Wi-Fi.

## Done when
You can explain every design choice in your solution to someone else, and
the result runs on the BeagleBone AI-64, not only in the container.

---
[← ROS 2 track](../README.md)
