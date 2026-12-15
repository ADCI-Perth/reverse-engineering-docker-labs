# Week 8: Containment breach

## Your brief

GhostBeacon reached the client through an emailed "invoice". Meanwhile a
contractor built them a "malware sandbox" with Docker, and it is the most
dangerous thing on their network. Before we analyse anything else, we fix how we
handle samples: every sample gets a hash, a custody log entry and a locked box.
Then we audit that sandbox, and read the invoice's macro without ever opening it.

## Start

| Step | Windows (PowerShell) | Mac / Linux |
|------|----------------------|-------------|
| Download the images (first time only) | `.\re.ps1 pull` | `make pull` |
| Start Week 8 | `.\re.ps1 run-week 8` | `make run-week8` |
| Open the workbench shell | `docker exec -it week08-workbench bash` | `docker exec -it week08-workbench bash` |

Week 8 runs one workbench (about 1 GB) on a network with no route out. Nothing
is run or debugged this week. Setup help is in the [Week 1 README](../week01/README.md).

The files are in `/workspace/week08` inside the workbench (read-only):

| Folder | What |
|--------|------|
| `lesson/` | `incoming/ghostbeacon-v1` (a sample as it arrived), `custody-log.csv` (a log to fill in), `timesheet.docm` (a harmless macro document) |
| `ctf/` | the sprint: `case08/docker-compose.unsafe.yaml`, `invoice-0815.docm` and a `README.txt` |
| `tools/` | `compose-check`, `audit-check` and `macro-check` (already on your PATH) |

Week 7's lab file is also there, read-only, at
`/workspace/week08-examples/week07-compose.yaml`, as an example of a safe one.

## Two rules this week

- **Never run `case08/docker-compose.unsafe.yaml`.** It is evidence. Its image
  names are fake, so it could not start anyway; read it with `cat -n`.
- **Never open a `.docm` in Word or LibreOffice.** Read macros with `olevba`.

Both documents are harmless training samples written for this unit. Treat them
as real anyway: that is the habit this week builds.

Work in your own folder:

```bash
mkdir -p /workspace/week08-work
cd /workspace/week08-work
```

## Stop

| Action | Windows (PowerShell) | Mac / Linux |
|--------|----------------------|-------------|
| Stop Week 8 | `.\re.ps1 stop-week 8` | `make stop-week8` |
| Stop everything | `.\re.ps1 stop-all` | `make stop-all` |
