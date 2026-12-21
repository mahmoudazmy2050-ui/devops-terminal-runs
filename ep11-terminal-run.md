**********************
Windows PowerShell transcript start
Start time: 20261221113855
Username: runnervm4wwbs\runneradmin
RunAs User: runnervm4wwbs\runneradmin
Configuration Name: 
Machine: runnervm4wwbs (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\9738a4e0-ab65-4ffc-a190-25fff6578ec6.ps1'
Process ID: 4248
PSVersion: 5.1.20348.6016
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.6016
BuildVersion: 10.0.20348.6016
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep11-transcript.txt
=== the tool we are using ===
v22.24.0
=== step 1: a normal function, and one that forgets return ===
Ù…Ø±Ø­Ø¨Ø§ Sara
undefined
=== step 2: arrow, default value, and any number of arguments ===
Ù…Ø±Ø­Ø¨Ø§ Sara
undefined
5
50 150
8
10
=== step 3: scope, the old way and the new way ===
var leaks
node : D:\a\_temp\ep11\scope.js:6
At D:\a\devops-terminal-runs\devops-terminal-runs\ep11-verify.ps1:61 char:1
+ node scope.js 2>&1 | Out-String -Stream
+ ~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (D:\a\_temp\ep11\scope.js:6:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

console.log(l)
            ^

ReferenceError: l is not defined
    at Object.<anonymous> (D:\a\_temp\ep11\scope.js:6:13)
    at Module._compile (node:internal/modules/cjs/loader:1781:14)
    at Object..js (node:internal/modules/cjs/loader:1913:10)
    at Module.load (node:internal/modules/cjs/loader:1505:32)
    at Function._load (node:internal/modules/cjs/loader:1309:12)
    at wrapModuleLoad (node:internal/modules/cjs/loader:254:19)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:171:5)
    at node:internal/main/run_main_module:36:49

Node.js v22.24.0
=== step 4: the closure counter ===
Ù…Ø±Ø­Ø¨Ø§ Sara
undefined
5
50 150
8
10
1 2 3
=== the files as they ended ===
--- funcs.js ---
function greet(name) {
  return `Ù…Ø±Ø­Ø¨Ø§ ${name}`
}
console.log(greet("Sara"))

function bad(name) {
  const msg = `Ù…Ø±Ø­Ø¨Ø§ ${name}`
}
console.log(bad("Sara"))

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

function counter() {
  let c = 0
  return () => ++c
}
const next = counter()
console.log(next(), next(), next())
--- scope.js ---
if (true) {
  var v = "var leaks"
  let l = "let stays"
}
console.log(v)
console.log(l)
=== clean up ===
temp folder removed: True
**********************
Windows PowerShell transcript end
End time: 20261221113859
**********************
