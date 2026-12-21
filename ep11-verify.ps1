# ep11-verify.ps1 - runs the episode 11 (functions) code on a real Windows runner.
# One functions file grows in three steps, and a small separate file shows the scope comparison so
# the deliberate crash does not stop the rest of the run. Every step is run and printed as it happens,
# so the transcript shows the file growing rather than four unrelated demos.
# Everything printed here is produced by the run. The script leaves the machine as it found it.
# Capture rule: every native call pipes its output through Out-String -Stream so Start-Transcript records it.
# One deliberate failure: the scope file reaches for a block-scoped variable from outside its block, so
# Node prints a real ReferenceError. That stderr is merged into stdout on purpose so the transcript keeps it.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep11'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== the tool we are using ==='
node -v | Out-String -Stream

Write-Output '=== step 1: a normal function, and one that forgets return ==='
@'
function greet(name) {
  return `مرحبا ${name}`
}
console.log(greet("Sara"))

function bad(name) {
  const msg = `مرحبا ${name}`
}
console.log(bad("Sara"))
'@ | Set-Content -Encoding utf8 funcs.js
node funcs.js | Out-String -Stream

Write-Output '=== step 2: arrow, default value, and any number of arguments ==='
@'

const add = (a, b) => a + b
console.log(add(2, 3))

function total(price, qty = 1) {
  return price * qty
}
console.log(total(50), total(50, 3))

const double = n => n * 2
console.log(double(4))

function sumAll(...nums) {
  return nums.reduce((a, b) => a + b, 0)
}
console.log(sumAll(1, 2, 3, 4))
'@ | Add-Content -Encoding utf8 funcs.js
node funcs.js | Out-String -Stream

Write-Output '=== step 3: scope, the old way and the new way ==='
@'
if (true) {
  var v = "var leaks"
  let l = "let stays"
}
console.log(v)
console.log(l)
'@ | Set-Content -Encoding utf8 scope.js
node scope.js 2>&1 | Out-String -Stream

Write-Output '=== step 4: the closure counter ==='
@'

function counter() {
  let c = 0
  return () => ++c
}
const next = counter()
console.log(next(), next(), next())
'@ | Add-Content -Encoding utf8 funcs.js
node funcs.js | Out-String -Stream

Write-Output '=== the files as they ended ==='
Write-Output '--- funcs.js ---'
Get-Content funcs.js -Encoding UTF8 | Write-Output
Write-Output '--- scope.js ---'
Get-Content scope.js -Encoding UTF8 | Write-Output

Write-Output '=== clean up ==='
Set-Location $env:RUNNER_TEMP
Remove-Item -Recurse -Force $root -ErrorAction SilentlyContinue
Write-Output ("temp folder removed: " + (-not (Test-Path $root)))
