$ErrorActionPreference = 'Stop'
$repoName = Read-Host 'Repository Name'; $repoLink = Read-Host 'Repository HTTPS or SSH'
git remote add $repoName $repoLink; git fetch $repoName; git merge "$repoName/main" --allow-unrelated-histories
Read-Host 'Press Enter to continue'; git add .; New-Item -ItemType Directory $repoName | Out-Null
git ls-tree -z --name-only "$repoName/main" | ForEach-Object { if ($_ -and (Test-Path $_)) { git mv $_ $repoName } }
git commit -m "Move $repoName into subfolder"
