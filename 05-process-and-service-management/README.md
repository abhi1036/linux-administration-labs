# 05 — Process and Service Management

**Status:** In progress

## Process inspection
```bash
ps aux
ps -ef
top
pgrep -a bash
sleep 300 &
echo $!
jobs
```

Inspect the test process with `ps`, then stop only that process with `kill PID`.

## Signals
- `SIGTERM` (15) asks a process to terminate cleanly.
- `SIGKILL` (9) forces termination; use it only as a last resort.

## Services and systemd
On a system using systemd:
```bash
systemctl status ssh
systemctl list-units --type=service --state=running
journalctl -u ssh --no-pager -n 50
```

WSL may not use systemd unless enabled. Check the environment before assuming service behavior matches a full VM.

## Practice tasks
- [ ] Inspect running processes and PID/PPID.
- [ ] Start a background test process and locate it.
- [ ] Send SIGTERM to your own test process.
- [ ] Inspect a service and its logs on a system using systemd.
- [ ] Compare WSL behavior with a Linux VM.
