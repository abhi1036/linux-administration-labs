# 07 — Server Administration

**Status:** In progress

## Package management (Ubuntu / Debian)
```bash
sudo apt update
apt list --upgradable
apt show curl
```

Install or remove software only where you are authorized to make changes.

## Logs
```bash
ls -lah /var/log
journalctl --no-pager -n 50
dmesg --level=err,warn
```

Some logs require elevated permissions. Check for secrets and identifying details before publishing log excerpts.

## Resource monitoring
```bash
uptime
free -h
df -h
du -sh /var/log
ps aux --sort=-%mem | head
ps aux --sort=-%cpu | head
```

## Time and scheduled tasks
```bash
date
timedatectl status
crontab -l
```

Cron and systemd timers vary by environment; WSL may behave differently from an always-on server.

## Practice tasks
- [ ] Inspect available package updates.
- [ ] Find a service-related log entry.
- [ ] Identify top CPU and memory processes.
- [ ] Inspect disk usage.
- [ ] Review current scheduled tasks.
