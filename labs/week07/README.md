# Week 7: Live fire

## Your brief

The client found a second copy of GhostBeacon on another server: a newer build.
Last week we read it from the outside. This week we run it, in a lab where the
only "internet" is a fake one we control, and watch what it really does: which
names it looks up, what it writes, what it sends, and what its server sends back.

## Start

| Step | Windows (PowerShell) | Mac / Linux |
|------|----------------------|-------------|
| Download the images (first time only) | `.\re.ps1 pull` | `make pull` |
| Start Week 7 | `.\re.ps1 run-week 7` | `make run-week7` |
| Open the workbench shell | `docker exec -it week07-workbench bash` | `docker exec -it week07-workbench bash` |

Week 7 runs two small containers (about 1.2 GB): the workbench and the fake
internet. Stop other weeks first. Setup help is in the [Week 1 README](../week01/README.md).

The files are in `/workspace/week07` inside the workbench (read-only):

| Folder | What |
|--------|------|
| `lesson/` | `updater` and `ghostbeacon-v1`, the two programs you read in Week 6, for the worksheet |
| `ctf/` | the sprint: `ghostbeacon-v2` and a `README.txt` |
| `tools/` | `live-check` (on your PATH) and `fakenet.py`, the fake internet's code |

## The fake internet

The workbench and the fake internet share a network with **no route out**. The
fake internet answers **every** name with its own address, accepts web and
port-443 connections, and writes everything it sees to
`/workspace/week07-fakenet/fakenet.log`. Nothing you run here can reach the real
internet.

*GhostBeacon* is a harmless training sample written for this unit: its server
names end in `.invalid`, it checks in at most three times, and it writes only
under `/tmp`. Treat it as if it were real anyway: capture first, then run, and
run it only inside the workbench, with `re-run`, `re-trace` or `re-debug`.

Work in your own folder:

```bash
mkdir -p /workspace/week07-work
cd /workspace/week07-work
```

Captures (`.pcap`) and traces you save in `/workspace` appear in the `workspace/`
folder of this repository on your computer.

## Stop

| Action | Windows (PowerShell) | Mac / Linux |
|--------|----------------------|-------------|
| Stop Week 7 | `.\re.ps1 stop-week 7` | `make stop-week7` |
| Stop everything | `.\re.ps1 stop-all` | `make stop-all` |
