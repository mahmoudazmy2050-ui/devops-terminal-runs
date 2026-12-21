# ep12-verify.ps1 - runs the episode 12 (arrays) code on a real Windows runner.
# One arrays file grows in four steps and is run after each step, so the transcript shows the file
# growing rather than four unrelated demos. Everything printed here is produced by the run.
# The script leaves the machine as it found it.
# Capture rule: every native call pipes its output through Out-String -Stream so Start-Transcript records it.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep12'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== the tool we are using ==='
node -v | Out-String -Stream

Write-Output '=== step 1: create, push, pop, shift, unshift ==='
@'
const fruits = ["تفاح", "موز", "برتقال"]
console.log(fruits[0], fruits.length)
fruits.push("عنب")
console.log(fruits)
console.log(fruits.pop(), fruits.shift(), fruits)
fruits.unshift("مانجو")
console.log(fruits)
'@ | Set-Content -Encoding utf8 arr.js
node arr.js | Out-String -Stream

Write-Output '=== step 2: map, filter, reduce ==='
@'

const nums = [5, 2, 8, 1, 9]
console.log(nums.map(n => n * 2))
console.log(nums.filter(n => n > 4))
console.log(nums.reduce((a, b) => a + b, 0))
'@ | Add-Content -Encoding utf8 arr.js
node arr.js | Out-String -Stream

Write-Output '=== step 3: find, findIndex, includes, and sort with and without a comparator ==='
@'

console.log(nums.find(n => n > 5), nums.findIndex(n => n > 5), nums.includes(8))
console.log([...nums].sort((a, b) => a - b))
console.log([10, 9, 1].sort())
console.log([10, 9, 1].sort((a, b) => a - b))
'@ | Add-Content -Encoding utf8 arr.js
node arr.js | Out-String -Stream

Write-Output '=== step 4: slice, forEach, destructuring, join and split ==='
@'

console.log(nums.slice(1, 3), nums)
nums.forEach((n, i) => console.log(i, n))
const [first, ...rest] = nums
console.log(first, rest)
console.log(nums.join(" - "), "a,b,c".split(","))
'@ | Add-Content -Encoding utf8 arr.js
node arr.js | Out-String -Stream

Write-Output '=== the file as it ended ==='
Get-Content arr.js -Encoding UTF8 | Write-Output

Write-Output '=== clean up ==='
Set-Location $env:RUNNER_TEMP
Remove-Item -Recurse -Force $root -ErrorAction SilentlyContinue
Write-Output ("temp folder removed: " + (-not (Test-Path $root)))
