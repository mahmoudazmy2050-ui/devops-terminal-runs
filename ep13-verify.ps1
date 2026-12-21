# ep13-verify.ps1 - runs the episode 13 (Objects & JSON) code on a real Windows runner.
# One objects file grows in four steps and is run after each step, so the transcript shows the file
# growing rather than four unrelated demos. Everything printed here is produced by the run.
# The script leaves the machine as it found it.
# Capture rule: every native call pipes its output through Out-String -Stream so Start-Transcript records it.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep13'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== the tool we are using ==='
node -v | Out-String -Stream
node -e "console.log('structuredClone:', typeof structuredClone)" | Out-String -Stream

Write-Output '=== step 1: create an object, dot access and bracket access ==='
@'
const user = {
  name: "Sara",
  age: 30,
  skills: ["JS", "Node"],
}
console.log(user.name, user["age"])
'@ | Set-Content -Encoding utf8 obj.js
node obj.js | Out-String -Stream

Write-Output '=== step 2: add, delete, keys, values, entries ==='
@'

user.email = "sara@example.com"
delete user.age
console.log(user)
console.log(Object.keys(user))
console.log(Object.values(user))
console.log(Object.entries(user))
'@ | Add-Content -Encoding utf8 obj.js
node obj.js | Out-String -Stream

Write-Output '=== step 3: shallow copy versus deep copy ==='
@'

const copy = { ...user, city: "Cairo" }
copy.name = "Ali"
console.log(user.name, copy.name)

const deep = structuredClone(user)
deep.skills.push("Docker")
console.log(user.skills, deep.skills)
'@ | Add-Content -Encoding utf8 obj.js
node obj.js | Out-String -Stream

Write-Output '=== step 4: stringify and parse, and what the conversion drops ==='
@'

const json = JSON.stringify(user)
console.log(json)
console.log(JSON.parse(json).name)
console.log(JSON.stringify({ a: undefined, b: 1, c: () => 1 }))
'@ | Add-Content -Encoding utf8 obj.js
node obj.js | Out-String -Stream

Write-Output '=== what the file looks like at the end ==='
Get-Content obj.js | Out-String -Stream
