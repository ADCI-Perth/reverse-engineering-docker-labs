# Week 1: Recruitment

## Your brief

You have just been recruited as a junior analyst at **Perth Threat Response**.
Your first job: three abandoned password vaults were recovered from a seized
laptop, and the case team needs them opened. You have a workbench, a debugger
and Ghidra. Report to your lecturer when you are ready.

## Set up (under 15 minutes)

You need Docker Desktop, set to **at least 4 GB of memory (5.5–6 GB recommended)**
(Docker Desktop -> Settings -> Resources). On an 8 GB laptop, also set swap to
0–1 GB. On Windows use PowerShell from the
repository folder. On Mac or Linux use a terminal.

**Windows, one-time:** PowerShell blocks scripts by default. In PowerShell, in this
folder, run:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
Get-ChildItem -Recurse | Unblock-File
```

(`Unblock-File` is needed if you downloaded the repository as a zip.)

| Step | Windows (PowerShell) | Mac / Linux |
|------|----------------------|-------------|
| Download the images (first time only, a few GB) | `.\re.ps1 pull` | `make pull` |
| Check your machine | `.\re.ps1 check-setup` | `make check-setup` |
| Start Week 1 | `.\re.ps1 run-week 1` | `make run-week1` |
| Open the workbench shell | `docker exec -it week01-workbench bash` | `docker exec -it week01-workbench bash` |

`.\re.ps1 re` / `make re` is a shortcut for the shell command above.
`check-setup` prints one `OK` or `FAIL` line per check and tells you how to fix
any failure.

The vault programs are in `/workspace/week01` inside the workbench (read-only).
Anything you save in `/workspace` appears in the `workspace/` folder of this
repository on your computer.

## Open Ghidra

Browse to <http://localhost:3070>. Ghidra runs in your browser; the first time,
accept Ghidra's user agreement. Your settings are kept between sessions. Put
Ghidra projects under `/workspace` so you keep them.

New Project and Import File are in Ghidra's **project window**, not in the
CodeBrowser where you read code (File → Close Tool takes you back). If you
close Ghidra and the page goes black, right-click the desktop and choose **Ghidra**.

## Apple-silicon Macs

The images are multi-arch, so Docker pulls native arm64 images. The vaults are
x86-64 programs; the workbench wrappers (`re-run`, `re-debug`, `re-trace`)
detect your Mac and handle the x86 emulation automatically. Just use the
wrappers instead of running the programs directly.

## Stop and clean up

| Action | Windows (PowerShell) | Mac / Linux |
|--------|----------------------|-------------|
| Stop Week 1 (keeps your Ghidra settings) | `.\re.ps1 stop-week 1` | `make stop-week1` |
| Stop everything | `.\re.ps1 stop-all` | `make stop-all` |
| Remove containers and saved Ghidra settings | `.\re.ps1 clean-all` | `make clean-all` |

Your files in `workspace/` are never deleted by these commands.
