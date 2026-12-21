# ep19-verify.ps1 - runs the episode 19 (inside Git: log, diff, reset, revert, stash) commands on a real Windows runner.
# Everything happens inside a scratch folder under RUNNER_TEMP, so the runner is left as it found it.
# The transcript shows git's own output, not typed-up output.
# Capture rule: every native call pipes its output through Out-String -Stream so Start-Transcript records it.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep19'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== the tool we are using ==='
git --version | Out-String -Stream

Write-Output '=== setup: a repository with three commits on one file ==='
$demo = Join-Path $root 'logdemo'
New-Item -ItemType Directory -Force -Path $demo | Out-Null
Set-Location $demo
git init -b main | Out-String -Stream
git config user.name "KMA Student" | Out-String -Stream
git config user.email "student@example.com" | Out-String -Stream
Set-Content -Path notes.txt -Value "line 1`nline 2" -Encoding utf8
git add notes.txt | Out-String -Stream
git commit -m "أول نسخة: ملاحظات" | Out-String -Stream
Add-Content -Path notes.txt -Value "line 3" -Encoding utf8
git commit -am "إضافة سطر تالت" | Out-String -Stream
Add-Content -Path notes.txt -Value "line 4" -Encoding utf8
git commit -am "إضافة سطر رابع" | Out-String -Stream

Write-Output '=== step 1: the difference before committing ==='
Add-Content -Path notes.txt -Value "line 5" -Encoding utf8
git diff | Out-String -Stream
git add notes.txt | Out-String -Stream
git diff --staged | Out-String -Stream

Write-Output '=== step 2: the log with stats ==='
git commit -m "إضافة سطر خامس" | Out-String -Stream
git log --oneline --stat | Out-String -Stream

Write-Output '=== step 3: the three kinds of reset ==='
git reset --soft HEAD~1 | Out-String -Stream
git status --short | Out-String -Stream
git reset HEAD | Out-String -Stream
git status --short | Out-String -Stream
git reset --hard | Out-String -Stream
git log --oneline | Out-String -Stream

Write-Output '=== step 4: the safe undo ==='
Add-Content -Path notes.txt -Value "line 5" -Encoding utf8
git commit -am "إضافة سطر خامس" | Out-String -Stream
git revert --no-edit HEAD | Out-String -Stream
git log --oneline | Out-String -Stream
Get-Content notes.txt -Encoding UTF8 | Out-String -Stream

Write-Output '=== step 5: stash and bring it back ==='
Add-Content -Path notes.txt -Value "line 6 مسودة" -Encoding utf8
git stash | Out-String -Stream
git stash list | Out-String -Stream
git stash pop | Out-String -Stream
git status --short | Out-String -Stream
