$pass=0; $warn=0; $fail=0
if (Get-Command docker -ErrorAction SilentlyContinue) { Write-Host '[PASS] docker command found'; $pass++ } else { Write-Host '[FAIL] docker not found'; $fail++ }
if (Get-Command docker -ErrorAction SilentlyContinue) { docker --version; docker info *> $null; if ($LASTEXITCODE -eq 0) { Write-Host '[PASS] Docker engine responding'; $pass++ } else { Write-Host '[FAIL] Docker engine unavailable; start Docker Desktop'; $fail++ }; docker run --rm hello-world *> $null; if ($LASTEXITCODE -eq 0) { Write-Host '[PASS] hello-world ran'; $pass++ } else { Write-Host '[FAIL] hello-world failed'; $fail++ } }
Write-Host "Pass: $pass  Warn: $warn  Fail: $fail"; if ($fail) { exit 1 }
