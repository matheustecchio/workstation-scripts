$ErrorActionPreference = 'Stop'
if (-not (Get-Command npm -ErrorAction SilentlyContinue)) { throw 'Install Node.js LTS first: winget install OpenJS.NodeJS.LTS' }
npm install --global yarn pnpm typescript ts-node eslint prettier opencode-ai
