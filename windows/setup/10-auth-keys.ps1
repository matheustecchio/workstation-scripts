$ErrorActionPreference = 'Stop'
$sshDir = Join-Path $HOME '.ssh'
New-Item -ItemType Directory -Force $sshDir | Out-Null
$gitName = Read-Host 'Git username'; $gitEmail = Read-Host 'Git email'
git config --global user.name $gitName; git config --global user.email $gitEmail
$private = Read-Host 'Path to private SSH key'; $public = Read-Host 'Path to public SSH key'
Copy-Item $private (Join-Path $sshDir 'id_ed25519') -Force; Copy-Item $public (Join-Path $sshDir 'id_ed25519.pub') -Force
ssh-add (Join-Path $sshDir 'id_ed25519')
if (-not (Get-Command gpg -ErrorAction SilentlyContinue)) { winget install --id GnuPG.Gpg4win --exact --accept-package-agreements --accept-source-agreements; throw 'Install Gpg4win, reopen PowerShell, and rerun to import GPG keys.' }
$gpgPrivate = Read-Host 'Path to private GPG key'; $gpgPublic = Read-Host 'Path to public GPG key'
gpg --import $gpgPrivate; gpg --import $gpgPublic
$keyId = Read-Host 'GPG key ID'
git config --global user.signingkey $keyId; git config --global commit.gpgsign true; git config --global gpg.program gpg
@("Host github.com", "  HostName github.com", "  User git", "  IdentityFile $($sshDir -replace '\\','/')/id_ed25519") | Add-Content (Join-Path $sshDir 'config')
Write-Host 'Verify SSH with: ssh -T git@github.com'
