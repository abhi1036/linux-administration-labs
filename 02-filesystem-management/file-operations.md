# 02 — Filesystem Management

**Status:** In progress

Use a dedicated practice directory; do not experiment on system paths.

## File and directory operations
```bash
mkdir -p ~/linux-labs/filesystem/demo
cd ~/linux-labs/filesystem/demo
touch notes.txt
printf "Linux lab notes\n" > notes.txt
mkdir reports
cp notes.txt reports/notes-copy.txt
mv reports/notes-copy.txt reports/notes.txt
ls -lah
```

## Inspect storage
```bash
df -h
du -sh ~/linux-labs
lsblk
```

WSL block-device and mount output may differ from a full Linux server.

## Links
```bash
ln notes.txt notes-hardlink.txt
ln -s notes.txt notes-symlink.txt
ls -li
readlink notes-symlink.txt
```

A hard link references the same inode. A symbolic link stores a path to its target.

## Metadata and archives
```bash
stat notes.txt
chmod 640 notes.txt
tar -czf filesystem-demo.tar.gz demo/
tar -tzf filesystem-demo.tar.gz
mkdir extracted
tar -xzf filesystem-demo.tar.gz -C extracted
```

## Practice tasks
- [ ] Create a nested directory structure.
- [ ] Copy, rename, and remove files in the practice directory.
- [ ] Compare `df` and `du` output.
- [ ] Create and inspect a symbolic link.
- [ ] Archive a directory and list its contents.

Double-check paths before using `rm`, especially with recursive flags, wildcards, or elevated privileges.
