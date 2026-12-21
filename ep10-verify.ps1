# ep10-verify.ps1 - runs the episode 10 (loops) code on a real Windows runner.
# One file grows in four steps: the three loop shapes, then skip and stop, then the two loops that
# walk a collection, then a loop inside a loop and a sum. Every step is run and printed as it happens,
# so the transcript shows the file growing rather than four unrelated demos.
# Everything printed here is produced by the run. The script leaves the machine as it found it.
# Capture rule: every native call pipes its stdout through Out-String -Stream so Start-Transcript records it.
# Nothing here writes to stderr on purpose: this episode has no deliberate failure.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep10'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== the tool we are using ==='
node -v | Out-String -Stream

Write-Output '=== step 1: the three loop shapes ==='
@'
for (let i = 1; i <= 5; i++) {
  console.log("رقم", i)
}

let n = 3
while (n > 0) {
  console.log("عد تنازلي", n)
  n--
}

let tries = 0
do {
  tries++
} while (tries < 3)
console.log("tries", tries)
'@ | Set-Content -Encoding utf8 loops.js
node loops.js | Out-String -Stream

Write-Output '=== step 2: skip and stop ==='
@'

for (let i = 1; i <= 10; i++) {
  if (i % 2 === 0) continue
  if (i > 7) break
  console.log("فردي", i)
}
'@ | Add-Content -Encoding utf8 loops.js
node loops.js | Out-String -Stream

Write-Output '=== step 3: walking an array and an object ==='
@'

const tools = ["git", "node", "docker"]
for (const t of tools) console.log(t)

const user = { name: "Sara", role: "admin" }
for (const key in user) {
  console.log(key, user[key])
}
'@ | Add-Content -Encoding utf8 loops.js
node loops.js | Out-String -Stream

Write-Output '=== step 4: a loop inside a loop, and the sum ==='
@'

for (let i = 1; i <= 3; i++) {
  let row = ""
  for (let j = 1; j <= 3; j++) row += i * j + " "
  console.log(row.trim())
}

let sum = 0
for (let i = 1; i <= 100; i++) sum += i
console.log(sum)
'@ | Add-Content -Encoding utf8 loops.js
node loops.js | Out-String -Stream

Write-Output '=== the whole file as it ended ==='
Get-Content loops.js -Encoding UTF8 | Write-Output

Write-Output '=== clean up ==='
Set-Location $env:RUNNER_TEMP
Remove-Item -Recurse -Force $root -ErrorAction SilentlyContinue
Write-Output ("temp folder removed: " + (-not (Test-Path $root)))
