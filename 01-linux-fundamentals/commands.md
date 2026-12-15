# 01 — Linux Fundamentals

**Status:** In progress  
**Environment:** Ubuntu 26.04.1 LTS on WSL 2  
**Progress:** Initial system inspection and directory navigation completed.

## Initial system inspection

Commands practiced:

```bash
pwd
whoami
hostname
uname -a
cat /etc/os-release
```

Observed environment:
- User: `abhi`
- Hostname: `ABHI-VICTUS`
- Home directory: `/home/abhi`
- Distribution: Ubuntu 26.04.1 LTS
- Kernel: Linux 6.18.1-microsoft-standard-WSL2
- Architecture: x86_64

## Navigation

```bash
ls
ls -la
ls -lh /
cd /etc
pwd
ls -lah
cd ~
pwd
```

Key options:
- `-a`: include hidden entries.
- `-l`: detailed listing.
- `-h`: human-readable sizes.
- `/`: filesystem root.
- `~`: current user's home directory.

**Navigation exercise:** Completed by the learner.

## Help and discovery

```bash
man ls
ls --help
type cd
command -v bash
apropos network
```

## Read and inspect

```bash
cat /etc/os-release
less /etc/os-release
head -n 10 /etc/passwd
tail -n 10 /etc/passwd
wc -l /etc/passwd
file /etc/os-release
```

## Search

```bash
grep "NAME" /etc/os-release
find . -type f -name "*.sh"
```

## Pipes and redirection

```bash
printf "alpha\nbeta\ngamma\n" > sample.txt
grep "beta" sample.txt
wc -l < sample.txt
printf "delta\n" >> sample.txt
sort sample.txt | uniq
```

- `>` writes/replaces; `>>` appends.
- `|` pipes standard output.
- `2>` redirects standard error.

## Practice tasks

- [x] Initial system inspection.
- [x] Navigate home, root, and `/etc`.
- [x] List normal, hidden, and detailed directory entries.
- [ ] Inspect files under `/var/log`.
- [ ] Find shell scripts under a practice directory.
- [ ] Save output, then append another result.
- [ ] Combine `grep` and `wc` in a pipeline.
- [ ] Read a manual page and record a useful option.

Record date, environment, commands, output, and troubleshooting as you complete each task.
