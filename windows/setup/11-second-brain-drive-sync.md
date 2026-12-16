# Second Brain sync on Windows

The Linux script uses systemd timers, which Windows does not provide. For an equivalent scheduled one-way Google Drive copy:

1. Install [rclone](https://rclone.org/downloads/) and configure a `gdrive` remote with `rclone config` (Google Drive authorization is required).
2. Save the vault path and destination folder. Use `rclone copy "$HOME\Documents\Second-Brain" "gdrive:Second Brain" --filter-from "$HOME\.config\rclone\second-brain.filter"`.
3. Create the filter file with the exclusions documented in `../linux/setup/11-second-brain-drive-sync.sh`.
4. Schedule that command every five minutes using Windows Task Scheduler. Do not sync credential files.

For Git repositories and backup files, install a Windows compatible backup tool separately; the Linux-specific systemd unit is not usable on Windows.
