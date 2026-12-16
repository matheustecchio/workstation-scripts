$profileDir = Split-Path -Parent $PROFILE
New-Item -ItemType Directory -Force $profileDir | Out-Null
$aliases = @'
function ll { Get-ChildItem -Force @args }
function gs { git status @args }
function ga { git add . }
function py { python @args }
function venv { python -m venv .venv }
function activate { . .\.venv\Scripts\Activate.ps1 }
function op { opencode @args }
'@
Add-Content -Path $PROFILE -Value "`n# Workstation aliases`n$aliases"
