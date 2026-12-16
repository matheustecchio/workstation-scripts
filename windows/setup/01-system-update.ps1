# Updates Windows through the built-in Windows Update provider.
Install-Module PSWindowsUpdate -Scope CurrentUser -Force
Import-Module PSWindowsUpdate
Get-WindowsUpdate -AcceptAll -Install -AutoReboot:$false
