**********************
Windows PowerShell transcript start
Start time: 20261221135337
Username: runnervm4wwbs\runneradmin
RunAs User: runnervm4wwbs\runneradmin
Configuration Name: 
Machine: runnervm4wwbs (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\c4fb5e5a-1fa4-4618-9bdd-d97280473e7c.ps1'
Process ID: 1944
PSVersion: 5.1.20348.6016
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.6016
BuildVersion: 10.0.20348.6016
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep15-transcript.txt
=== the tool we are using ===
v22.24.0
fetch: function
=== step 1: a promise and the order things run in ===
بعد النداء مباشرة
نجح: تمام
=== step 2: all, allSettled and race ===
بعد النداء مباشرة
الكل: [ 1, 2 ]
[ 'fulfilled', 'rejected' ]
نجح: تمام
الأول: سريع
=== step 3: await inside try and catch ===
بعد النداء مباشرة
الكل: [ 1, 2 ]
[ 'fulfilled', 'rejected' ]
نجح: تمام
الأول: سريع
اتمسك: الطلب رجع خطأ
=== step 4: a local server and a real request ===
بعد النداء مباشرة
الكل: [ 1, 2 ]
نجح: تمام
[ 'fulfilled', 'rejected' ]
الأول: سريع
اتمسك: الطلب رجع خطأ
200 true application/json
{ id: 1, name: 'Sara' }
404 false
{ error: 'not found' }
=== what the promise file looks like at the end ===
const wait = (ms, value) => new Promise((resolve) => setTimeout(() => resolve(value), ms))
const fail = (ms, message) => new Promise((_, reject) => setTimeout(() => reject(new Error(message)), ms))

wait(50, "تمام").then((v) => console.log("نجح:", v))
console.log("بعد النداء مباشرة")

const all = await Promise.all([wait(30, 1), wait(20, 2)])
console.log("الكل:", all)

const settled = await Promise.allSettled([wait(10, "ok"), fail(10, "فشل")])
console.log(settled.map((r) => r.status))

const first = await Promise.race([wait(5, "سريع"), wait(50, "بطيء")])
console.log("الأول:", first)

try {
  await fail(5, "الطلب رجع خطأ")
} catch (e) {
  console.log("اتمسك:", e.message)
}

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
**********************
Windows PowerShell transcript end
End time: 20261221135340
**********************
