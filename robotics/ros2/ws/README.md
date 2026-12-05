# Your ROS 2 workspace

Mount this folder into the course container as `/config/workspace` (see
[lesson 00](../00-what-is-ros2/README.md)) and create packages in `src/`:

```bash
cd /config/workspace/src && ros2 pkg create --build-type ament_python my_py_pkg --dependencies rclpy std_msgs
cd /config/workspace && colcon build --symlink-install && source install/setup.bash
```

`build/`, `install/` and `log/` are git-ignored; only `src/` is committed.
