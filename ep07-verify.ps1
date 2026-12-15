# Episode 7 verification - Python, venv, and the full tool check.
# Runs every command the episode shows, in order, in one run.
$ErrorActionPreference = 'Stop'
$root = Join-Path $env:TEMP ("ep07-" + [guid]::NewGuid().ToString('N').Substring(0,6))
New-Item -ItemType Directory -Path $root | Out-Null
try {
  Write-Output "=== versions ==="
  python --version | Out-String -Stream
  pip --version | Out-String -Stream

  Set-Location $root
  Write-Output "=== first python script ==="
  New-Item -ItemType Directory hello-python | Out-Null
  Set-Location hello-python
  Set-Content hello.py 'print("hello from python")'
  python hello.py | Out-String -Stream

  Write-Output "=== venv and one library ==="
  python -m venv .venv
  & .\.venv\Scripts\Activate.ps1
  pip install --quiet requests
  python -c "import requests, sys; print('requests', requests.__version__)" | Out-String -Stream
  Write-Output ("prompt shows venv: " + ($env:VIRTUAL_ENV -ne $null))
  deactivate

  Write-Output "=== full tool check ==="
  Set-Location $root
  $tools = "git", "node", "npm", "pnpm", "python", "code", "ssh"
  foreach ($t in $tools) {
    $cmd = Get-Command $t -ErrorAction SilentlyContinue
    "$t : $($cmd.Source)"
  }
}
finally {
  Set-Location $env:TEMP
  Remove-Item -Recurse -Force $root -ErrorAction SilentlyContinue
  Write-Output "=== clean up ==="
  Write-Output ("temp folder removed: " + (-not (Test-Path $root)))
}
