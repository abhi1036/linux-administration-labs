# Linux Administration Labs

Hands-on Linux administration practice using **Ubuntu 26.04.1 LTS on WSL 2**. This repository is a learning journal and lab collection covering command-line fundamentals, filesystem management, users and permissions, Bash automation, processes, services, networking, SSH, and troubleshooting.

> **Project status:** Repository structure and starter documentation are complete. Hands-on validation is ongoing; individual learning areas are marked complete only after the practical commands or scripts have been run and documented. Examples are starting points; adapt paths and usernames to your environment.

## Environment
- OS: Ubuntu 26.04.1 LTS
- Runtime: WSL 2 on Windows 11
- Kernel: Linux 6.18.1-microsoft-standard-WSL2 (as reported during initial lab setup)
- Shell: Bash

## Repository map
| Area | Topics |
|---|---|
| [01 — Linux fundamentals](01-linux-fundamentals/commands.md) | Navigation, help, pipes, redirection |
| [02 — Filesystem management](02-filesystem-management/file-operations.md) | Files, directories, links, archives, disk usage |
| [03 — Users and permissions](03-users-and-permissions/permissions.md) | Users, groups, ownership, modes, sudo |
| [04 — Bash scripting](04-bash-scripting/) | Variables, conditions, loops, exit codes |
| [05 — Processes and services](05-process-and-service-management/README.md) | Process inspection, signals, systemd |
| [06 — Networking and SSH](06-networking-and-ssh/README.md) | IP, ports, DNS, routes, SSH |
| [07 — Server administration](07-server-administration/README.md) | Packages, logs, updates, resource checks |
| [08 — Troubleshooting](08-troubleshooting/README.md) | Diagnostic workflow |
| [Scripts](scripts/) | Reusable read-only system checks |

## Getting started
```bash
sudo apt update
sudo apt upgrade
sudo apt install -y curl wget git tree zip unzip
git clone https://github.com/abhi1036/linux-administration-labs.git
cd linux-administration-labs
bash 04-bash-scripting/system_info.sh
bash scripts/system_info.sh
```

Scripts are invoked with `bash` so executable permissions are not required. Inspect scripts before running them; use elevated privileges only when necessary.

## Project completion status
- [x] Repository structure and topic folders created
- [x] Starter documentation added for all listed learning areas
- [x] Initial system information and navigation exercises documented
- [ ] Practical exercises verified across all learning areas
- [ ] Scripts tested and results documented

The repository setup is complete; the full Linux administration learning path is not yet marked complete.

## Lab workflow
For each lab, record the objective, environment, commands, sanitized output, troubleshooting, and status (Not started / In progress / Verified). Never commit passwords, private keys, access tokens, or unredacted host configuration.

## Learning checklist
- [ ] Linux navigation and command-line fundamentals
- [ ] Filesystem operations, links, archives, and disk usage
- [ ] Users, groups, ownership, and permissions
- [ ] Bash variables, conditions, loops, functions, and exit codes
- [ ] Processes, signals, and service management
- [ ] IP addressing, DNS, ports, routing, and SSH
- [ ] Package management, logs, and resource monitoring
- [ ] Troubleshooting scenarios and documented fixes

## Author
**Abhishek Gadekar** · [GitHub](https://github.com/abhi1036) · [Portfolio](https://github.com/abhi1036/portfolio.io)

Educational practice only. Test commands that modify users, permissions, networking, services, or storage in a disposable environment first.
