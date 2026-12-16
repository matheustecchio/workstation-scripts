# workstation-scripts

Scripts for setting up Linux and Windows workstations.

## Structure

- `linux/`: original Bash scripts for Ubuntu/Linux Mint, including setup, Docker helpers, and `merge_repo.sh`.
- `windows/`: PowerShell equivalents, Windows Docker helpers, and `merge_repo.ps1`.

## Windows

Run PowerShell as your normal user. Some package installs may request elevation. Install the base tools with:

```powershell
.\windows\setup\setup.ps1
```

Run an individual step with `& .\windows\setup\05-vscode.ps1`. Docker utilities are available through `& .\windows\docker\main.ps1`. Read `windows/setup/11-second-brain-drive-sync.md` for the sync procedure; Task Scheduler replaces systemd timers.

Windows mappings use WinGet for software, PowerShell profile functions in place of Bash aliases, and Docker Desktop with its WSL 2 backend in place of the Linux Docker service. Flatpak and Bash-it are Linux-only; Discord has a WinGet alternative. The sync setup requires rclone, Google Drive OAuth configuration, and a Task Scheduler job. GPG import requires Gpg4win. For Linux-specific items without a direct Windows equivalent, read the matching `.md` notes or install instruction printed by the script.

## Linux

From the repository root, run:

```bash
bash linux/setup/setup.sh
bash linux/docker/main.sh
```

The setup targets Ubuntu/Linux Mint. The Second Brain step expects `~/Documents/Second-Brain`, installs/configures rclone when needed, and creates a user systemd timer. See `linux/setup/11-second-brain-drive-sync.sh` for options and exclusions.
