# What it does
Ejects your external drives when you close your macbook's lid or when your macbook sleeps. A background service observes the clam shell state and sleep state and triggers shell scripts accordingly to modify the state of disks. Refer to the diagram below for the trigger behavior:

![Architecture Diagram](./public/images/architecture.jpg)

# Todo List
- [ ] Implement the eject-external-disks.sh
- [ ] Implement the remount-external-disks.sh
    - [ ] Use mount | grep -E '^/dev/disk4.*' to disk ejected state.
- [ ] Create the background service
