# 01 — Linux Fundamentals

**Status:** In progress

## Navigation
```bash
pwd
ls -lah
cd /etc
cd ~
cd -
```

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
- [ ] Inspect files under `/var/log`.
- [ ] Find shell scripts under a practice directory.
- [ ] Save output, then append another result.
- [ ] Combine `grep` and `wc` in a pipeline.
- [ ] Read a manual page and record a useful option.

Record date, environment, commands, output, and troubleshooting as you complete each task.
