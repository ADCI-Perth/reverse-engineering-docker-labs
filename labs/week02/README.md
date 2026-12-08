# Week 2: Evidence locker

## Your brief

The police bagged a USB stick at the contractor's flat. The file names look
harmless, but the evidence locker's scanner flagged every one. Work out what
each file really is from its bytes, without running anything. Then recover
three hidden items for the case file.

## Start

| Step | Windows (PowerShell) | Mac / Linux |
|------|----------------------|-------------|
| Download the images (first time only) | `.\re.ps1 pull` | `make pull` |
| Start Week 2 | `.\re.ps1 run-week 2` | `make run-week2` |
| Open the workbench shell | `docker exec -it week02-workbench bash` | `docker exec -it week02-workbench bash` |

Setup help (Docker memory, PowerShell execution policy) is in the
[Week 1 README](../week01/README.md).

The evidence is in `/workspace/week02` inside the workbench (read-only):

| Folder | What |
|--------|------|
| `basics/` | six tiny files for the pre-class page "Everything is a number" |
| `evidence/` | eight files with misleading names (worksheet Part 1 and 2) |
| `entropy/` | three versions of one ledger (worksheet Part 3) |
| `tools/` | `entropy.py` |
| `ctf/` | the three challenge-sprint files |

**Never run a file from this folder.** Every file is harmless and built for
this unit, but the habit matters: identify first, from the bytes.

Anything you save in `/workspace` appears in the `workspace/` folder of this
repository on your computer.

## CyberChef

Browse to <http://localhost:3071>. CyberChef runs on your laptop, so nothing
you paste into it leaves your machine. Useful operations this week: **From
Hex**, **Render Image**, **From Base64**, **Entropy**.

## Stop

| Action | Windows (PowerShell) | Mac / Linux |
|--------|----------------------|-------------|
| Stop Week 2 | `.\re.ps1 stop-week 2` | `make stop-week2` |
| Stop everything | `.\re.ps1 stop-all` | `make stop-all` |
