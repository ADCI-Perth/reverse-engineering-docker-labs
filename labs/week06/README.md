# Week 6: First contact

## Your brief

A client found a process called `kworker/0:1` on one of their Linux servers. It
looked like a kernel thread, but it was not. Their admin copied the file to us.
Before anyone runs anything, we find out what it is from the outside: hash it,
read it, list what it asks the system for, and write it down on a triage card.
That card is what the incident team reads first.

## Start

| Step | Windows (PowerShell) | Mac / Linux |
|------|----------------------|-------------|
| Download the images (first time only) | `.\re.ps1 pull` | `make pull` |
| Start Week 6 | `.\re.ps1 run-week 6` | `make run-week6` |
| Open the workbench shell | `docker exec -it week06-workbench bash` | `docker exec -it week06-workbench bash` |
| Ghidra | <http://localhost:3070> | <http://localhost:3070> |
| CyberChef | <http://localhost:3071> | <http://localhost:3071> |

Week 6 runs the workbench, Ghidra and CyberChef together (about 4.25 GB). Stop
other weeks first. Setup help (Docker memory, PowerShell execution policy) is in
the [Week 1 README](../week01/README.md).

The files are in `/workspace/week06` inside the workbench (read-only):

| Folder | What |
|--------|------|
| `lesson/` | `updater`, the sample for the worksheet, and `triage-card.md`, the card you fill in |
| `ctf/` | the sprint: `ghostbeacon` and a `README.txt` |
| `tools/` | `case-check` (already on your PATH) |

## Static only

This week nothing gets run. The samples are not executable, and keep them that
way: do not `chmod +x` them. The workbench has no route to the internet. Week 7
runs the same sample in a safe fake internet.

Everything here is in-house software written for this unit. *GhostBeacon* is a
harmless training sample that behaves like a simple Linux backdoor: its server
names can never resolve on the real internet and it changes nothing outside
`/tmp`. Treat it as if it were real anyway: that is the habit this week builds.

Work in your own folder:

```bash
mkdir -p /workspace/week06-work
cd /workspace/week06-work
```

Anything you save in `/workspace` appears in the `workspace/` folder of this
repository on your computer, and Ghidra sees it too.

## Stop

| Action | Windows (PowerShell) | Mac / Linux |
|--------|----------------------|-------------|
| Stop Week 6 | `.\re.ps1 stop-week 6` | `make stop-week6` |
| Stop everything | `.\re.ps1 stop-all` | `make stop-all` |
