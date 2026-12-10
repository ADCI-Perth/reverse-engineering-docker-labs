# Week 4: Vault 307

## Your brief

The contractor kept his real secrets in a lockbox program he called Vault 307.
Six locks. Every wrong answer sets off an alarm, and he logs the alarms. The
answers are not written in the file, but the vault has to check them, and you
can watch it do that. Today you learn the debugger, then you open the vault.

## Start

| Step | Windows (PowerShell) | Mac / Linux |
|------|----------------------|-------------|
| Download the images (first time only) | `.\re.ps1 pull` | `make pull` |
| Start Week 4 | `.\re.ps1 run-week 4` | `make run-week4` |
| Open the workbench shell | `docker exec -it week04-workbench bash` | `docker exec -it week04-workbench bash` |
| Ghidra (optional) | <http://localhost:3070> | <http://localhost:3070> |

Week 4 runs the workbench and Ghidra together (about 4 GB). Stop other weeks
first. Setup help (Docker memory, PowerShell execution policy) is in the
[Week 1 README](../week01/README.md).

The files are in `/workspace/week04` inside the workbench (read-only):

| Folder | What |
|--------|------|
| `lesson/` | `frames.c` and the program built from it, `frames`, for the worksheet |
| `ctf/` | `vault307` and a `README.txt` with the rules |

Work in your own folder, so your files (and the vault's `answers.txt` and
`alarms.log`) are kept:

```bash
mkdir -p /workspace/week04-work
cd /workspace/week04-work
```

Anything you save in `/workspace` appears in the `workspace/` folder of this
repository on your computer.

## Debugging

Use `re-debug`, not plain `gdb`: it works the same on Windows, Linux and Apple
Silicon Macs. The program starts **stopped**, so set breakpoints first, then
type `continue`.

```bash
re-debug /workspace/week04/lesson/frames
```

## Stop

| Action | Windows (PowerShell) | Mac / Linux |
|--------|----------------------|-------------|
| Stop Week 4 | `.\re.ps1 stop-week 4` | `make stop-week4` |
| Stop everything | `.\re.ps1 stop-all` | `make stop-all` |
