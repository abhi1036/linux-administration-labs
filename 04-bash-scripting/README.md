# 04 — Bash Scripting

**Status:** In progress

Topics: shebangs, variables, quoting, arguments, conditions, loops, functions, exit codes, validation, and logging.

## Run examples
```bash
bash system_info.sh
bash deploy.sh /var/www/html
```

The deployment example is a **dry-run**: it validates the target and prints what it would do. It does not install packages, copy files, or alter services.

## Practice tasks
- [ ] Run both starter scripts.
- [ ] Change a variable and observe output.
- [ ] Add argument validation.
- [ ] Write a loop to check several paths.
- [ ] Use exit codes to report success/failure.
- [ ] Add a timestamped logging function.
