param([ValidateSet('safe','full')][string]$Mode)
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) { throw 'docker command not found' }
if (-not $Mode) { $Mode = Read-Host 'Cleanup mode [safe/full]' }
if ($Mode -notin @('safe','full')) { throw 'Usage: docker-cleanup.ps1 [safe|full]' }
docker system df
if ((Read-Host "Proceed with '$Mode' cleanup? [y/N]") -notmatch '^(y|yes)$') { Write-Host 'Cancelled'; exit }
if ($Mode -eq 'safe') { docker container prune -f; docker image prune -f; docker builder prune -f } else { docker system prune -a --volumes -f }
docker system df
