# ep09-verify.ps1 - runs the episode 9 (operators and conditions) code on a real Windows runner.
# One file grows in four steps: the invoice is computed, then compared, then used to decide, then
# fed into the logic block. Every step is run and printed as it happens, so the transcript shows
# the file growing rather than four unrelated demos.
# Everything printed here is produced by the run. The script leaves the machine as it found it.
# Capture rule: every native call pipes its stdout through Out-String -Stream so Start-Transcript records it.
# Nothing here writes to stderr on purpose: this episode has no deliberate failure.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep09'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== the tool we are using ==='
node -v | Out-String -Stream

Write-Output '=== step 1: the invoice ==='
@'
const price = 120, qty = 3
console.log(price * qty, price % 7, 2 ** 5, 10 / 4, Math.floor(10 / 4))
'@ | Set-Content -Encoding utf8 cond.js
node cond.js | Out-String -Stream

Write-Output '=== step 2: the comparisons ==='
@'

console.log(5 == "5", 5 === "5", 5 != "5", 5 !== "5")
console.log(0 == false, 0 === false, null == undefined, null === undefined)
'@ | Add-Content -Encoding utf8 cond.js
node cond.js | Out-String -Stream

Write-Output '=== step 3: the decision ==='
@'

let score = 72
if (score >= 90) {
  console.log("A")
} else if (score >= 70) {
  console.log("B")
} else {
  console.log("C")
}

const city = "Cairo"
switch (city) {
  case "Cairo": console.log("القاهرة"); break
  case "Alex": console.log("اسكندرية"); break
  default: console.log("مدينة تانية")
}
'@ | Add-Content -Encoding utf8 cond.js
node cond.js | Out-String -Stream

Write-Output '=== step 4: the logic and the shortcuts ==='
@'

const isMember = true
console.log(isMember && score > 50, isMember || false, !isMember)
console.log(score >= 50 ? "ناجح" : "راسب")
const user = {}
console.log(user?.name ?? "ضيف")
console.log(0 || 5, 0 ?? 5)
'@ | Add-Content -Encoding utf8 cond.js
node cond.js | Out-String -Stream

Write-Output '=== the whole file as it ended ==='
Get-Content cond.js -Encoding UTF8 | Write-Output

Write-Output '=== clean up ==='
Set-Location $env:RUNNER_TEMP
Remove-Item -Recurse -Force $root -ErrorAction SilentlyContinue
Write-Output ("temp folder removed: " + (-not (Test-Path $root)))
