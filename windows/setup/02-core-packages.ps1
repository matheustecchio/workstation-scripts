$ErrorActionPreference = 'Stop'
$packages = @('Git.Git','Microsoft.PowerShell','Microsoft.VisualStudioCode','Google.Chrome','Python.Python.3.12','OpenJS.NodeJS.LTS','EclipseAdoptium.Temurin.21.JDK','GoLang.Go','Microsoft.WindowsTerminal','BurntSushi.ripgrep.MSVC','sharkdp.fd','junegunn.fzf','jqlang.jq','ajeetdsouza.zoxide','JanDeDobbeleer.OhMyPosh','Microsoft.PowerToys')
foreach ($id in $packages) { winget install --id $id --exact --accept-package-agreements --accept-source-agreements }
if (Get-Command npm -ErrorAction SilentlyContinue) { npm install --global yarn pnpm typescript ts-node eslint prettier opencode-ai }
