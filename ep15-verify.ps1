# ep15-verify.ps1 - runs the episode 15 (promises, async/await and HTTP) code on a real Windows runner.
# One promise file grows in four steps and is run after each step, so the transcript shows the file
# growing rather than four unrelated demos. Everything printed here is produced by the run.
# The script leaves the machine as it found it: the local server is closed inside the file.
# Capture rule: every native call pipes its output through Out-String -Stream so Start-Transcript records it.
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:RUNNER_TEMP 'ep15'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Set-Location $root

Write-Output '=== the tool we are using ==='
node -v | Out-String -Stream
node -e "console.log('fetch:', typeof fetch)" | Out-String -Stream

Write-Output '=== step 1: a promise and the order things run in ==='
@'
const wait = (ms, value) => new Promise((resolve) => setTimeout(() => resolve(value), ms))
const fail = (ms, message) => new Promise((_, reject) => setTimeout(() => reject(new Error(message)), ms))

wait(50, "تمام").then((v) => console.log("نجح:", v))
console.log("بعد النداء مباشرة")
'@ | Set-Content -Encoding utf8 promise.mjs
node promise.mjs | Out-String -Stream

Write-Output '=== step 2: all, allSettled and race ==='
@'

const all = await Promise.all([wait(30, 1), wait(20, 2)])
console.log("الكل:", all)

const settled = await Promise.allSettled([wait(10, "ok"), fail(10, "فشل")])
console.log(settled.map((r) => r.status))

const first = await Promise.race([wait(5, "سريع"), wait(50, "بطيء")])
console.log("الأول:", first)
'@ | Add-Content -Encoding utf8 promise.mjs
node promise.mjs | Out-String -Stream

Write-Output '=== step 3: await inside try and catch ==='
@'

try {
  await fail(5, "الطلب رجع خطأ")
} catch (e) {
  console.log("اتمسك:", e.message)
}
'@ | Add-Content -Encoding utf8 promise.mjs
node promise.mjs | Out-String -Stream

Write-Output '=== step 4: a local server and a real request ==='
@'

import { createServer } from "node:http"

const server = createServer((req, res) => {
  if (req.url === "/api/user") {
    res.writeHead(200, { "Content-Type": "application/json" })
    res.end(JSON.stringify({ id: 1, name: "Sara" }))
  } else {
    res.writeHead(404, { "Content-Type": "application/json" })
    res.end(JSON.stringify({ error: "not found" }))
  }
})

await new Promise((r) => server.listen(3000, r))

const res = await fetch("http://localhost:3000/api/user")
console.log(res.status, res.ok, res.headers.get("content-type"))
console.log(await res.json())

const bad = await fetch("http://localhost:3000/nope")
console.log(bad.status, bad.ok)
console.log(await bad.json())

server.close()
'@ | Add-Content -Encoding utf8 promise.mjs
node promise.mjs | Out-String -Stream

Write-Output '=== what the promise file looks like at the end ==='
Get-Content promise.mjs | Out-String -Stream
