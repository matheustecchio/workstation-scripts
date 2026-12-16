$ErrorActionPreference = 'Continue'
$steps = Get-ChildItem $PSScriptRoot -Filter '*.ps1' | Where-Object Name -ne 'setup.ps1' | Sort-Object Name
foreach ($step in $steps) { Write-Host "`n===== $($step.Name) ====="; & $step.FullName; if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) { Write-Warning "Exit code $LASTEXITCODE" } }
Write-Host "`nRead 11-second-brain-drive-sync.md for the scheduled sync setup."
