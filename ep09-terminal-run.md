**********************
Windows PowerShell transcript start
Start time: 20261221102445
Username: runnervm4wwbs\runneradmin
RunAs User: runnervm4wwbs\runneradmin
Configuration Name: 
Machine: runnervm4wwbs (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\3c189050-f4a0-4e45-a40e-d920b8ddfbb5.ps1'
Process ID: 340
PSVersion: 5.1.20348.6016
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.6016
BuildVersion: 10.0.20348.6016
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep09-transcript.txt
=== the tool we are using ===
v22.24.0
=== step 1: the invoice ===
360 1 32 2.5 2
=== step 2: the comparisons ===
360 1 32 2.5 2
true false false true
true false true false
=== step 3: the decision ===
360 1 32 2.5 2
true false false true
true false true false
B
القاهرة
=== step 4: the logic and the shortcuts ===
360 1 32 2.5 2
true false false true
true false true false
B
القاهرة
true true false
ناجح
ضيف
5 0
=== the whole file as it ended ===
const price = 120, qty = 3
console.log(price * qty, price % 7, 2 ** 5, 10 / 4, Math.floor(10 / 4))

console.log(5 == "5", 5 === "5", 5 != "5", 5 !== "5")
console.log(0 == false, 0 === false, null == undefined, null === undefined)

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

const isMember = true
console.log(isMember && score > 50, isMember || false, !isMember)
console.log(score >= 50 ? "ناجح" : "راسب")
const user = {}
console.log(user?.name ?? "ضيف")
console.log(0 || 5, 0 ?? 5)
=== clean up ===
temp folder removed: True
**********************
Windows PowerShell transcript end
End time: 20261221102447
**********************
