# ROS 2 · 04 — Services: request and response (Python and C++)

**Watch first** (local copies need `scripts/fetch-videos.sh robotics/ros2` once):
- [Part 5: Services, Requests, and Responses with Python](https://www.youtube.com/watch?v=lxg1QJw5FgM&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/05-Introduction_to_ROS_Part_5_-_Services_Requests_and_Responses_with_Python_DigiKey.mp4)
- [Part 6: Services, Requests, and Responses with C++](https://www.youtube.com/watch?v=zuwU5CKMXh4&list=PLEBQazB0HUySWueUF2zNyrA8LSX3rDvE7) · [▶ local copy](../videos/06-Introduction_to_ROS_Part_6_-_Services_Requests_and_Responses_with_C++_DigiKey.mp4)

## Why this exists
Some interactions are questions, not streams: "calibrate now", "what is your config?", "reset the odometry". A service gives one response per request.

## Mental model
A service is an **RPC** over DDS: two hidden topics (request and reply) matched by a sequence id. Clients should call it **asynchronously**; a synchronous call made from inside a callback deadlocks a single-threaded executor, because the executor that would deliver the reply is busy waiting for it.

```
 client ──request(a,b)──► server: cb computes a+b ──response(sum)──► client future
```

## Hands-on (on the PC, in the course container)
Write `minimal_server` and `minimal_client` in both languages (reference: `upstream/introduction-to-ros/workspace/src/my_cpp_pkg/src/minimal_server.cpp`, `minimal_client.cpp`). Use `example_interfaces/srv/AddTwoInts` first. The client must use `call_async` (Python) / `async_send_request` (C++) and wait on the future without blocking the executor.

## On the BeagleBone AI-64
Expose a `std_srvs/srv/SetBool` service on the board that turns a user LED on or off through `/sys/class/leds/*/brightness`. This is your first ROS ↔ hardware bridge.

Keep board-side code as an application in the
[beaglebone-ai64](https://github.com/code-locker/beaglebone-ai64) repo
(`applications/<name>/`) when it needs drivers or cross-builds; keep ROS 2
packages in [`../ws/src/`](../ws/README.md) here.

## Exercises
1. Reproduce the deadlock: make a synchronous call inside a timer callback with a single-threaded executor. Then fix it with a `MultiThreadedExecutor` + `ReentrantCallbackGroup`, or with async.
2. Add a timeout and a retry to the client.
3. Measure the service round-trip time on localhost and over Wi-Fi.

## Remember forever
```
create_service(Type, 'name', cb(req, resp) -> resp)
create_client(Type, 'name'); wait_for_service(); call_async(req)
never block on a future inside a callback of the same single-threaded executor
services = short work; actions = long work with feedback and cancel
```

## Self-test questions
1. Why can a synchronous service call deadlock?
2. When would you choose an action over a service?
3. What happens to a request if the server dies mid-call?

---
[← ROS 2 track](../README.md)
