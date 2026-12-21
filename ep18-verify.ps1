# ep18-verify.ps1 - runs the episode 18 (branches: merge, conflict, rebase) commands on a real Windows runner.
# Everything happens inside a scratch folder under RUNNER_TEMP, so the runner is left as it found it.
# The transcript shows git's own output, not typed-up output.
# Capture rule: every native call pipes its output through Out-String -Stream so Start-Transcript records it.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep18'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== the tool we are using ==='
git --version | Out-String -Stream

Write-Output '=== setup: a repository with one commit ==='
$demo = Join-Path $root 'branchdemo'
New-Item -ItemType Directory -Force -Path $demo | Out-Null
Set-Location $demo
git init -b main | Out-String -Stream
git config user.name "KMA Student" | Out-String -Stream
git config user.email "student@example.com" | Out-String -Stream
Set-Content -Path README.md -Value "# مشروعي" -Encoding utf8
Set-Content -Path app.js -Value 'console.log("مرحبا")' -Encoding utf8
git add . | Out-String -Stream
git commit -m "إضافة ملف التشغيل" | Out-String -Stream
git branch --show-current | Out-String -Stream

Write-Output '=== step 1: a new branch and work on it ==='
git switch -c feature/login 2>&1 | Out-String -Stream
Set-Content -Path app.js -Value 'console.log("شاشة الدخول")' -Encoding utf8
Set-Content -Path login.txt -Value 'login form' -Encoding utf8
git add . | Out-String -Stream
git commit -m "شاشة الدخول" | Out-String -Stream
git branch --show-current | Out-String -Stream

Write-Output '=== step 2: back on main, edit the same line ==='
git switch main 2>&1 | Out-String -Stream
Set-Content -Path app.js -Value 'console.log("رسالة الترحيب")' -Encoding utf8
git commit -am "تعديل رسالة الترحيب" | Out-String -Stream

Write-Output '=== step 3: merge stops on a conflict ==='
git merge feature/login 2>&1 | Out-String -Stream
git status --short | Out-String -Stream

Write-Output '=== the conflict markers inside app.js ==='
Get-Content app.js -Encoding UTF8 | Out-String -Stream

Write-Output '=== step 4: resolve, add, commit, and read the graph ==='
Set-Content -Path app.js -Value 'console.log("شاشة الدخول - رسالة الترحيب")' -Encoding utf8
git add app.js | Out-String -Stream
git commit -m "حل التعارض: دمج شاشة الدخول مع رسالة الترحيب" | Out-String -Stream
git log --oneline --graph --all | Out-String -Stream

Write-Output '=== step 5: a second branch for rebase ==='
git switch -c feature/footer 2>&1 | Out-String -Stream
Set-Content -Path footer.txt -Value 'footer' -Encoding utf8
git add . | Out-String -Stream
git commit -m "إضافة الفوتر" | Out-String -Stream
git switch main 2>&1 | Out-String -Stream
Set-Content -Path header.txt -Value 'header' -Encoding utf8
git add . | Out-String -Stream
git commit -m "إضافة الهيدر" | Out-String -Stream
git switch feature/footer 2>&1 | Out-String -Stream
git rebase main 2>&1 | Out-String -Stream
git log --oneline --graph --all | Out-String -Stream

Write-Output '=== the same log on main, to show the difference ==='
git switch main 2>&1 | Out-String -Stream
git log --oneline --graph --all | Out-String -Stream
