# ep14-verify.ps1 - runs the episode 14 (modules and error handling) code on a real Windows runner.
# Two module files, then one error file that grows in three steps and is run after each step, so the
# transcript shows the file growing rather than unrelated demos. Everything printed here comes from the run.
# The script leaves the machine as it found it.
# Capture rule: every native call pipes its output through Out-String -Stream so Start-Transcript records it.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep14'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== the tool we are using ==='
node -v | Out-String -Stream

Write-Output '=== step 1: a file that exports, a file that imports ==='
New-Item -ItemType Directory -Force -Path (Join-Path $root 'mod') | Out-Null
@'
export const pi = 3.14
export function add(a, b) {
  return a + b
}
export default function multiply(a, b) {
  return a * b
}
'@ | Set-Content -Encoding utf8 mod\math.mjs
@'
import multiply, { add, pi } from "./math.mjs"
console.log(add(2, 3), multiply(2, 3), pi)
'@ | Set-Content -Encoding utf8 mod\main.mjs
node mod\main.mjs | Out-String -Stream

Write-Output '=== step 2: try, catch and finally ==='
@'
function divide(a, b) {
  if (b === 0) throw new Error("مش بنقسم على صفر")
  return a / b
}

try {
  console.log(divide(10, 2))
  console.log(divide(10, 0))
} catch (e) {
  console.log("خطأ:", e.name, "-", e.message)
} finally {
  console.log("خلصنا")
}
'@ | Set-Content -Encoding utf8 err.js
node err.js | Out-String -Stream

Write-Output '=== step 3: a custom error type ==='
@'

class ValidationError extends Error {
  constructor(field) {
    super(`القيمة غلط في الحقل: ${field}`)
    this.name = "ValidationError"
  }
}

try {
  throw new ValidationError("email")
} catch (e) {
  console.log(e.name, "-", e.message)
  console.log(e instanceof ValidationError, e instanceof Error)
}
'@ | Add-Content -Encoding utf8 err.js
node err.js | Out-String -Stream

Write-Output '=== step 4: the error from a bad JSON parse ==='
@'

try {
  JSON.parse("{name: 1}")
} catch (e) {
  console.log(e.name, "-", e.message)
}
'@ | Add-Content -Encoding utf8 err.js
node err.js | Out-String -Stream

Write-Output '=== what the error file looks like at the end ==='
Get-Content err.js | Out-String -Stream
