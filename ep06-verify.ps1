# ep06-verify.ps1 - runs the episode 6 (Node.js, npm, pnpm) commands on a real Windows runner.
# Everything printed here is produced by the run. The script leaves the machine as it found it.
# Set-ExecutionPolicy is deliberately NOT here: it changes a machine security setting.
# Capture fix: each native call below pipes its output through Out-String -Stream so that
# Start-Transcript records it. The commands, their order and their arguments are unchanged.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep06'
New-Item -ItemType Directory -Force -Path $root | Out-Null
$hadPnpm = $null -ne (Get-Command pnpm -ErrorAction SilentlyContinue)

Write-Output '=== versions ==='
node -v 2>&1 | Out-String -Stream
npm -v 2>&1 | Out-String -Stream

Write-Output '=== first node script ==='
Set-Location $root
New-Item -ItemType Directory -Force -Path (Join-Path $root 'hello-node') | Out-Null
Set-Location (Join-Path $root 'hello-node')
Set-Content index.js 'console.log("hello", process.version)'
node index.js 2>&1 | Out-String -Stream

Write-Output '=== npm: package.json and one library ==='
npm init -y 2>&1 | Out-String -Stream
npm install dayjs 2>&1 | Out-String -Stream
Get-ChildItem | Select-Object Name | Format-Table -HideTableHeaders | Out-String
node -e "console.log(require('dayjs')().format('YYYY'))" 2>&1 | Out-String -Stream

Write-Output '=== pnpm ==='
corepack enable 2>&1 | Out-String -Stream
pnpm -v 2>&1 | Out-String -Stream
Set-Location $root
New-Item -ItemType Directory -Force -Path (Join-Path $root 'hello-pnpm') | Out-Null
Set-Location (Join-Path $root 'hello-pnpm')
pnpm init 2>&1 | Out-String -Stream
pnpm add dayjs 2>&1 | Out-String -Stream
Get-ChildItem | Select-Object Name | Format-Table -HideTableHeaders | Out-String

Write-Output '=== clean up ==='
Set-Location $env:RUNNER_TEMP
if (-not $hadPnpm) { corepack disable }
Remove-Item -Recurse -Force $root -ErrorAction SilentlyContinue
Write-Output ("temp folder removed: " + (-not (Test-Path $root)))
Write-Output ("pnpm still on the machine: " + ($null -ne (Get-Command pnpm -ErrorAction SilentlyContinue)))
