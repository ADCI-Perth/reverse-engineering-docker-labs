# Week 0: set up your machine (do this at home, before Week 1)

You need about 25 GB of free disk space and a few GB of downloads. Allow 30 to 45 minutes
the first time, mostly waiting for the download. This is a setup guide only; the Week 1
lab is in [`labs/week01`](labs/week01/README.md).

## 1. Install Docker Desktop

- **Windows 10/11:** download Docker Desktop from <https://www.docker.com/products/docker-desktop/>
  and install it. Keep "Use WSL 2" ticked if offered (or the Hyper-V backend if your IT
  team uses that). Restart if asked, then start Docker Desktop and wait until it says
  **Engine running**.
- **macOS (Apple silicon):** download the **Apple chip** build, drag it to Applications and
  start it. Wait for "Engine running".
- **macOS (Intel):** download the **Intel chip** build instead. Everything else is the same;
  the images run natively and no emulation is involved.
- **Windows: virtualisation must be on.** Docker needs hardware virtualisation (Intel VT-x /
  AMD-V, called "Virtualization Technology" or "SVM Mode") enabled in your BIOS/UEFI. Check in
  Task Manager -> Performance -> CPU: "Virtualization: Enabled". If it says Disabled, enable it
  in the BIOS (search your laptop model for how). WSL 2 must also be installed: in PowerShell
  run `wsl --install`, restart, then start Docker Desktop.
- **Git:** install Git from <https://git-scm.com/downloads> if `git --version` fails.
  (Mac users may be offered Xcode command-line tools: accept.)

## 2. Give Docker enough memory

Docker Desktop -> **Settings -> Resources**:

| Setting | Value |
|---------|-------|
| Memory | **at least 4 GB**; **5 GB recommended** (more is not needed: every lab is capped to fit in 5 GB) |
| Swap | **0 to 1 GB on an 8 GB laptop** (more swap just fills your disk) |

Click **Apply & restart**.

**Sanity check:** in a terminal run `docker version`. You should see both a **Client** and a
**Server** section. If the Server section is missing or shows an error, Docker Desktop is
not running yet (wait for "Engine running").

**Docker will not start on an 8 GB laptop?** That happens when memory plus swap is more
than Windows can give it. Lower Memory (4 GB is enough to run Week 1) and set Swap to 0
or 1 GB, apply, and close other big programs (browsers, Teams) first. If you use the
WSL 2 backend, the limits live in `%UserProfile%\.wslconfig`
(`[wsl2]`, `memory=4GB`, `swap=1GB`), then run `wsl --shutdown` and start Docker
Desktop again.

## 3. Get the lab files

Open PowerShell (Windows: press the Windows key, type `PowerShell`, Enter) or Terminal
(Mac: Cmd+Space, type `Terminal`, Enter) and move to a folder you keep your coursework in
(for example `cd Documents`):

```
git clone https://github.com/ADCI-Perth/reverse-engineering-docker-labs.git
cd reverse-engineering-docker-labs
```

Every `.\re.ps1` / `make` command in this guide is run in that `reverse-engineering-docker-labs`
folder. (Windows tip: in File Explorer, open the folder, click the address bar, type
`powershell` and press Enter to get a PowerShell already in the right place.)

A folder with spaces in its name (for example "My Uni Work") is fine.

## 4. Windows only, one-time: allow PowerShell scripts

PowerShell blocks scripts by default, so `.\re.ps1` fails with "running scripts is
disabled on this system". In PowerShell, in the repository folder, run:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
Get-ChildItem -Recurse | Unblock-File
```

`Unblock-File` is only needed if you downloaded the repository as a zip instead of using
`git clone`. Mac and Linux: skip this step.

## 5. Download the lab images (at home, first time only)

This is a few GB. Do it on home Wi-Fi, not on campus Wi-Fi in class.

| Windows (PowerShell) | Mac / Linux |
|----------------------|-------------|
| `.\re.ps1 pull` | `make pull` |

Windows has no `make`; always use `.\re.ps1`.

## 6. Check your machine

| Windows (PowerShell) | Mac / Linux |
|----------------------|-------------|
| `.\re.ps1 check-setup` | `make check-setup` |

You should see only `OK` lines. Any `FAIL` line says what is wrong and how to fix it
(Docker not running, memory under 4 GB, port 3070 in use, images not downloaded).

## 7. Try Week 1 once (recommended)

| Windows (PowerShell) | Mac / Linux |
|----------------------|-------------|
| `.\re.ps1 run-week 1` | `make run-week1` |

Docker Desktop may ask **"Share this folder?"** (Hyper-V backend) the first time it sees
a new path. Answer **Yes**. If you dismissed it, open Docker Desktop -> Settings ->
Resources -> **File sharing**, add the folder that contains the repository, and Apply.
Until you do, starting the lab hangs on the mount.

Then open <http://localhost:3070>. The first time Ghidra shows its **user agreement**:
accept it once. It is remembered in the `cyb307_ghidra_config` Docker volume, so you will
not be asked again after `stop-week` / `run-week`. Stop the lab with
`.\re.ps1 stop-week 1` or `make stop-week1`.

## Common problems

| Symptom | Fix |
|---------|-----|
| "running scripts is disabled on this system" | Step 4. |
| Lab start hangs, a "share this folder" window is hiding behind other windows | Step 7: answer Yes, or add the folder under File sharing. |
| "Docker is not reachable" | Start Docker Desktop and wait for "Engine running". |
| Docker will not start on an 8 GB laptop | Step 2: memory 4 GB, swap 0 to 1 GB, close other programs. |
| Port 3070 already in use | Stop whatever uses it (`.\re.ps1 stop-all`), then retry. |
| Ghidra's File menu has no New Project | You are in the CodeBrowser. Use File → Close Tool to get back to the project window. |
| Ghidra page is black | Right-click the desktop and choose Ghidra. If it stays black, restart Docker Desktop, then run the week again. |
| Ghidra asks for the user agreement every time | Do not run `clean-all` between sessions; it deletes the saved settings volume. |

## USB fallback (no home internet)

Your lecturer can give you a USB stick containing `re-base-latest-<arch>.tar` and
`re-ghidra-latest-<arch>.tar`, where `<arch>` is `amd64` (Windows / Intel) or `arm64`
(Apple silicon Mac). Copy the two files for your machine into the repository folder (`*.tar` files there are
ignored by git), then:

```
docker load -i re-base-latest-amd64.tar
docker load -i re-ghidra-latest-amd64.tar
```

(use the `arm64` files on a Mac). The images load already named
`ghcr.io/adci-perth/re-base:latest` and `ghcr.io/adci-perth/re-ghidra:latest`, which is
what the lab looks for, so skip `pull`. If `docker images` shows a different name,
tag them yourself:

```
docker tag <name-you-see>:<tag> ghcr.io/adci-perth/re-base:latest
docker tag <name-you-see>:<tag> ghcr.io/adci-perth/re-ghidra:latest
```

Then continue at step 6.
