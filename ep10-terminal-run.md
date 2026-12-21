**********************
Windows PowerShell transcript start
Start time: 20261221105024
Username: runnervm4wwbs\runneradmin
RunAs User: runnervm4wwbs\runneradmin
Configuration Name: 
Machine: runnervm4wwbs (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\5fe275a5-4bca-463b-824e-49fb9bdc3d16.ps1'
Process ID: 1464
PSVersion: 5.1.20348.6016
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.6016
BuildVersion: 10.0.20348.6016
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep10-transcript.txt
=== the tool we are using ===
v22.24.0
=== step 1: the three loop shapes ===
رقم 1
رقم 2
رقم 3
رقم 4
رقم 5
عد تنازلي 3
عد تنازلي 2
عد تنازلي 1
tries 3
=== step 2: skip and stop ===
رقم 1
رقم 2
رقم 3
رقم 4
رقم 5
عد تنازلي 3
عد تنازلي 2
عد تنازلي 1
tries 3
فردي 1
فردي 3
فردي 5
فردي 7
=== step 3: walking an array and an object ===
رقم 1
رقم 2
رقم 3
رقم 4
رقم 5
عد تنازلي 3
عد تنازلي 2
عد تنازلي 1
tries 3
فردي 1
فردي 3
فردي 5
فردي 7
git
node
docker
name Sara
role admin
=== step 4: a loop inside a loop, and the sum ===
رقم 1
رقم 2
رقم 3
رقم 4
رقم 5
عد تنازلي 3
عد تنازلي 2
عد تنازلي 1
tries 3
فردي 1
فردي 3
فردي 5
فردي 7
git
node
docker
name Sara
role admin
1 2 3
2 4 6
3 6 9
5050
=== the whole file as it ended ===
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

for (let i = 1; i <= 10; i++) {
  if (i % 2 === 0) continue
  if (i > 7) break
  console.log("فردي", i)
}

const tools = ["git", "node", "docker"]
for (const t of tools) console.log(t)

const user = { name: "Sara", role: "admin" }
for (const key in user) {
  console.log(key, user[key])
}

for (let i = 1; i <= 3; i++) {
  let row = ""
  for (let j = 1; j <= 3; j++) row += i * j + " "
  console.log(row.trim())
}

let sum = 0
for (let i = 1; i <= 100; i++) sum += i
console.log(sum)
=== clean up ===
temp folder removed: True
**********************
Windows PowerShell transcript end
End time: 20261221105027
**********************
