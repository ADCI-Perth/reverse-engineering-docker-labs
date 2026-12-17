# Week 9: Shrink-wrapped

## Your brief

The client's scanner passed `/var/tmp/.kworker-update` as clean, because there
was nothing readable to find: the program was packed with UPX and the packer's
markers were filed off, so the scanner's unpacker refused it. A line in their
crontab fetches it every 20 minutes, hidden under layers of encoding. This week
you learn to spot a packed file, unpack UPX, repair a damaged UPX file, and peel
string layers with FLOSS and CyberChef. Everything is static.

## Start

| Step | Windows (PowerShell) | Mac / Linux |
|------|----------------------|-------------|
| Download the images (first time only) | `.\re.ps1 pull` | `make pull` |
| Start Week 9 | `.\re.ps1 run-week 9` | `make run-week9` |
| Open the workbench shell | `docker exec -it week09-workbench bash` | `docker exec -it week09-workbench bash` |
| Ghidra | <http://localhost:3070> | <http://localhost:3070> |
| CyberChef | <http://localhost:3071> | <http://localhost:3071> |

Week 9 runs the workbench (about 1 GB), Ghidra (about 3 GB) and CyberChef. The
workbench has no route out. Setup help is in the [Week 1 README](../week01/README.md).

The files are in `/workspace/week09` inside the workbench (read-only):

| Folder | What |
|--------|------|
| `lesson/` | `notes` (a tiny program), `notes.upx` (the same, packed), `notes-broken` (packed, markers damaged), `layers` (three hidden notes) |
| `ctf/` | the sprint: `kworker-update`, `crontab.txt` and a `README.txt` |
| `tools/` | `entropy.py` and `case-check` (already on your PATH) |

## Two rules this week

- **Never run `ctf/kworker-update`.** It is not executable on purpose. The lesson
  programs are harmless and may be run.
- **Never paste any part of `ctf/crontab.txt` into a shell.** Decode it in
  CyberChef or Python.

Both sprint files are harmless training samples written for this unit (every
server name ends in `.invalid`). Treat them as real anyway.

Work in your own folder:

```bash
mkdir -p /workspace/week09-work
cd /workspace/week09-work
```

## Stop

| Action | Windows (PowerShell) | Mac / Linux |
|--------|----------------------|-------------|
| Stop Week 9 | `.\re.ps1 stop-week 9` | `make stop-week9` |
| Stop everything | `.\re.ps1 stop-all` | `make stop-all` |
