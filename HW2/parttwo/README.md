# Problem 2: Container Runtime CLI

This folder contains a custom, lightweight container runtime designed to mimic a simplified version of Docker, implemented as a CLI in Bash.

## Features
- Namespace Isolation: UTS, PID, MNT, and NET.
- chroot: Changes the root directory to an isolated Ubuntu 20.04 filesystem.
- Memory Limit: Limits memory usage using Linux cgroups.

## How to Run
1. Ensure you have the Ubuntu 20.04 rootfs bootstrapped at `/opt/ubuntu_rootfs`.
2. Give execution permissions:
   chmod +x mycontainer
3. Run with hostname and optional memory limit:
   sudo ./mycontainer my-isolated-box 64

## Execution Output
erfmtr@ubuntu:~/HW2/parttwo$ sudo mount -o remount,rw /sys/fs/cgroup
erfmtr@ubuntu:~/HW2/parttwo$ sudo ./mycontainer my-isolated-box 64
root@my-isolated-box:/# ps fax
    PID TTY      STAT   TIME COMMAND
      1 ?        S      0:00 /bin/bash
     12 ?        R+     0:00 ps fax
