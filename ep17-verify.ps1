# ep17-verify.ps1 - runs the episode 17 (Git basics) commands on a real Windows runner.
# Everything happens inside a scratch folder under RUNNER_TEMP, including the bare remote and the clone,
# so the runner is left as it found it. The transcript shows git's own output, not typed-up output.
# Capture rule: every native call pipes its output through Out-String -Stream so Start-Transcript records it.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep17'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== the tool we are using ==='
git --version | Out-String -Stream

Write-Output '=== step 1: a new repository, identity, status, and the first commit ==='
$demo = Join-Path $root 'gitdemo'
New-Item -ItemType Directory -Force -Path $demo | Out-Null
Set-Location $demo
git init -b main | Out-String -Stream
git config user.name "KMA Student" | Out-String -Stream
git config user.email "student@example.com" | Out-String -Stream
Set-Content -Path README.md -Value "# مشروعي" -Encoding utf8
git status --short | Out-String -Stream
git add README.md | Out-String -Stream
git commit -m "أول كوميت: ملف التعريف" | Out-String -Stream

Write-Output '=== step 2: a second commit and the short log ==='
Set-Content -Path app.js -Value 'console.log("مرحبا")' -Encoding utf8
git add . | Out-String -Stream
git commit -m "إضافة ملف التشغيل" | Out-String -Stream
git log --oneline | Out-String -Stream

Write-Output '=== step 3: push to a bare remote ==='
$remote = Join-Path $root 'remote.git'
git init --bare -b main $remote | Out-String -Stream
git push $remote main 2>&1 | Out-String -Stream

Write-Output '=== step 4: clone the remote somewhere else ==='
Set-Location $root
git clone $remote clone1 2>&1 | Out-String -Stream
Get-ChildItem -Name clone1 | Out-String -Stream

Write-Output '=== the log inside the clone ==='
Set-Location (Join-Path $root 'clone1')
git log --oneline | Out-String -Stream
