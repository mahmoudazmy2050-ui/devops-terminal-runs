# ep08-verify.ps1 - runs the episode 8 (JavaScript variables and data types) code on a real Windows runner.
# Everything printed here is produced by the run. The script leaves the machine as it found it.
# Capture rule: every native call pipes its stdout through Out-String -Stream so Start-Transcript records it.
# The one deliberate exception is the const reassignment: its message is written to stderr by node, so that
# single call merges 2>&1 on purpose. Nothing else here touches stderr.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep08'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== let, const and the types ==='
@'
let age = 25
const name = "Sara"
let isActive = true
let nothing = null
let notSet

console.log(typeof age)
console.log(typeof name)
console.log(typeof isActive)
console.log(typeof nothing)
console.log(typeof notSet)
'@ | Set-Content -Encoding utf8 ep08a.js
node ep08a.js | Out-String -Stream

Write-Output '=== joining text and variables ==='
@'
let age = 25
const name = "Sara"

console.log("مرحبا", name, "عمرك", age)
console.log(`مرحبا ${name}، عمرك ${age}`)
'@ | Set-Content -Encoding utf8 ep08b.js
node ep08b.js | Out-String -Stream

Write-Output '=== change let and protect const ==='
@'
let age = 25
age = 26
console.log(age)
'@ | Set-Content -Encoding utf8 ep08c.js
node ep08c.js | Out-String -Stream

@'
const name = "Sara"
name = "Omar"
'@ | Set-Content -Encoding utf8 ep08d.js
node ep08d.js 2>&1 | Out-String -Stream

Write-Output '=== type surprises ==='
@'
console.log("5" + 3, "5" - 3)
console.log(0.1 + 0.2)
console.log(Number("12"), Number("12abc"))
console.log(typeof [], Array.isArray([]))
'@ | Set-Content -Encoding utf8 ep08e.js
node ep08e.js | Out-String -Stream

Write-Output '=== clean up ==='
Set-Location $env:RUNNER_TEMP
Remove-Item -Recurse -Force $root -ErrorAction SilentlyContinue
Write-Output ("temp folder removed: " + (-not (Test-Path $root)))
