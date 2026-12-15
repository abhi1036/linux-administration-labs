# 03 — Users and Permissions

**Status:** In progress

## Inspect identity
```bash
whoami
id
groups
getent passwd "$USER"
getent group
```

## Permission modes
Example: `-rwxr-xr--`

| Permission | File meaning | Directory meaning |
|---|---|---|
| `r` | Read contents | List entries |
| `w` | Modify contents | Create/remove entries |
| `x` | Execute file | Traverse/search |

## Practice in a safe directory
```bash
mkdir -p ~/linux-labs/permissions
cd ~/linux-labs/permissions
touch example.txt
chmod 640 example.txt
stat -c "%A %a %U:%G %n" example.txt
chmod u+x example.txt
```

## Ownership
```bash
ls -l example.txt
stat example.txt
```

Administrative examples for a disposable VM only:
```bash
# sudo groupadd labgroup
# sudo useradd -m -s /bin/bash labuser
# sudo usermod -aG labgroup labuser
# sudo chown labuser:labgroup example.txt
```

## sudo
```bash
sudo -l
sudo -v
```

Use `sudo` only for operations that actually require elevated privileges.

## Practice tasks
- [ ] Inspect UID, GID, and groups.
- [ ] Set a file to mode 640 and explain the result.
- [ ] Compare file and directory execute permissions.
- [ ] Inspect ownership under your home directory.
- [ ] In a disposable VM, create a lab user/group and verify membership.

Document permission-denied cases, diagnosis, and the least-privilege fix.
