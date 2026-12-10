# Week 5: Cheat codes

## Your brief

The contractor wrote a little game for the office, *Courier 307*. His last notes
only show up if you win, and he rigged it so nobody can. You are not going to
play fair: read his code, find the checks, and change them. Then match optimised
code to its source, and take a first look at a field sample.

## Start

| Step | Windows (PowerShell) | Mac / Linux |
|------|----------------------|-------------|
| Download the images (first time only) | `.\re.ps1 pull` | `make pull` |
| Start Week 5 | `.\re.ps1 run-week 5` | `make run-week5` |
| Open the workbench shell | `docker exec -it week05-workbench bash` | `docker exec -it week05-workbench bash` |
| Ghidra | <http://localhost:3070> | <http://localhost:3070> |

Week 5 runs the workbench and Ghidra together (about 4 GB). Stop other weeks
first. Setup help (Docker memory, PowerShell execution policy) is in the
[Week 1 README](../week01/README.md).

The files are in `/workspace/week05` inside the workbench (read-only):

| Folder | What |
|--------|------|
| `lesson/` | `patterns.c` and `door.c`, and the programs built from them, for the worksheet |
| `ctf/` | the sprint: `courier307`, `match307` with `snippets.txt`, `mirage307`, and a `README.txt` |
| `tools/` | `patch-check`, `match-check` and `field-check` (already on your PATH) |

Everything here is in-house software written for this unit. You may copy it and
patch the copies. *Mirage 307* is a harmless training mimic of a well-known IoT
malware: it has no network code.

Work in your own folder, and always patch a **copy**:

```bash
mkdir -p /workspace/week05-work
cd /workspace/week05-work
```

Anything you save in `/workspace` appears in the `workspace/` folder of this
repository on your computer, and Ghidra sees it too.

## Patching

- `rasm2 -a x86 -b 64 'jmp 0x10'` shows the bytes of an instruction.
- `r2 -q -w -e bin.relocs.apply=true -c 's ADDRESS; wx BYTES' mycopy` writes bytes at an address.
- `cmp -l original mycopy` and `radiff2 original mycopy` show what you changed.
- In Ghidra: right-click an instruction, **Patch Instruction**, then **File → Export Program**,
  format **Original File**. Run `chmod +x` on the exported file.

## Stop

| Action | Windows (PowerShell) | Mac / Linux |
|--------|----------------------|-------------|
| Stop Week 5 | `.\re.ps1 stop-week 5` | `make stop-week5` |
| Stop everything | `.\re.ps1 stop-all` | `make stop-all` |
