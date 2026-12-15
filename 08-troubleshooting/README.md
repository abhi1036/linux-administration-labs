# 08 — Troubleshooting Playbook

**Status:** In progress

Use a repeatable process: observe, gather evidence, isolate the layer, make one change, and verify.

## Command not found
```bash
command -v toolname
echo "$PATH"
cat /etc/os-release
```

Check package installation and PATH.

## Permission denied
```bash
id
namei -l /path/to/file
stat /path/to/file
```

Check directory traversal permissions, file permissions, ownership, and whether elevated access is truly needed.

## Disk full
```bash
df -h
df -i
du -xhd1 /var 2>/dev/null | sort -h
```

Distinguish byte capacity from inode exhaustion. Do not delete files blindly.

## Service unavailable
```bash
systemctl status SERVICE
journalctl -u SERVICE --no-pager -n 100
ss -lntp
```

Replace SERVICE with the actual service name. If systemd is unavailable, inspect the process and service manager used by that environment.

## Network connection failure
Check the destination address, DNS resolution, route, listening port, firewall rules, and application health.

```bash
ip addr
ip route
getent hosts example.com
ss -tulpen
curl -v --connect-timeout 5 http://127.0.0.1:PORT/
```

## Incident note template
```text
Date/time:
Environment:
Symptom:
Impact:
Commands and evidence:
Root cause:
Resolution:
Verification:
Prevention / follow-up:
```

Never include credentials, private keys, tokens, or unredacted production logs in incident notes.
