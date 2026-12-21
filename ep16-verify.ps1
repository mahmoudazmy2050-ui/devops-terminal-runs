# ep16-verify.ps1 - runs the episode 16 (TypeScript) code on a real Windows runner.
# tsc is installed, then four small TypeScript files are compiled and run: two compile cleanly,
# two are rejected by the compiler on purpose so the transcript shows the real error messages.
# Everything printed here is produced by the run.
# The script leaves the machine as it found it.
# Capture rule: every native call pipes its output through Out-String -Stream so Start-Transcript records it.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep16'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== the tools we are using ==='
node -v | Out-String -Stream
npm install -g typescript 2>&1 | Out-String -Stream
tsc -v | Out-String -Stream

Write-Output '=== step 1: declaration, inference, and a typed function ==='
@'
let studentName: string = "Sara"
let age = 21
const skills: string[] = ["JS", "TS"]

console.log(studentName, age, skills)

function greet(name: string, title?: string): string {
  return title ? `أهلاً ${title} ${name}` : `أهلاً ${name}`
}
console.log(greet("Sara"), greet("Sara", "م."))
'@ | Set-Content -Encoding utf8 basics.ts
tsc basics.ts | Out-String -Stream
node basics.js | Out-String -Stream

Write-Output '=== step 2: a type error the compiler refuses ==='
@'
let count: number = 5
count = "خمسة"
console.log(count)
'@ | Set-Content -Encoding utf8 error.ts
tsc error.ts 2>&1 | Out-String -Stream

Write-Output '=== step 3: an interface, a union type, and narrowing ==='
@'
interface User {
  id: number
  name: string
  email?: string
}

type Status = "active" | "banned"

function printUser(user: User, status: Status) {
  console.log(user.id, user.name, user.email ?? "مفيش إيميل", status)
}

const sara: User = { id: 1, name: "Sara" }
printUser(sara, "active")

function format(value: string | number) {
  if (typeof value === "number") return value.toFixed(2)
  return value.trim()
}
console.log(format(3.14159), format("  نص  "))
'@ | Set-Content -Encoding utf8 iface.ts
tsc iface.ts | Out-String -Stream
node iface.js | Out-String -Stream

Write-Output '=== step 4: a missing property, and unknown that must be checked ==='
@'
interface User {
  id: number
  name: string
  email?: string
}

const u: User = { id: 1 }
'@ | Set-Content -Encoding utf8 bad.ts
tsc bad.ts 2>&1 | Out-String -Stream

@'
let raw: unknown = "نص"
console.log((raw as string).length)

function parse(input: unknown) {
  if (typeof input === "string") return input.toUpperCase()
  return "مش نص"
}
console.log(parse("sara"), parse(5))
'@ | Set-Content -Encoding utf8 unk.ts
tsc unk.ts | Out-String -Stream
node unk.js | Out-String -Stream

Write-Output '=== what the compiler produced ==='
Get-ChildItem -Name *.js | Out-String -Stream
