**********************
Windows PowerShell transcript start
Start time: 20261215104433
Username: runnervm7itno\runneradmin
RunAs User: runnervm7itno\runneradmin
Configuration Name: 
Machine: runnervm7itno (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\84f92acf-cbc8-4567-8797-9c2aacec15e5.ps1'
Process ID: 4392
PSVersion: 5.1.20348.5773
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.5773
BuildVersion: 10.0.20348.5773
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep08-transcript.txt
=== let, const and the types ===
number
string
boolean
object
undefined
=== joining text and variables ===
مرحبا Sara عمرك 25
مرحبا Sara، عمرك 25
=== change let and protect const ===
26
node : D:\a\_temp\ep08\ep08d.js:2
At D:\a\devops-terminal-runs\devops-terminal-runs\ep08-verify.ps1:49 char:1
+ node ep08d.js 2>&1 | Out-String -Stream
+ ~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (D:\a\_temp\ep08\ep08d.js:2:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

name = "Omar"
     ^

TypeError: Assignment to constant variable.
    at Object.<anonymous> (D:\a\_temp\ep08\ep08d.js:2:6)
    at Module._compile (node:internal/modules/cjs/loader:1781:14)
    at Object..js (node:internal/modules/cjs/loader:1913:10)
    at Module.load (node:internal/modules/cjs/loader:1505:32)
    at Function._load (node:internal/modules/cjs/loader:1309:12)
    at wrapModuleLoad (node:internal/modules/cjs/loader:254:19)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:171:5)
    at node:internal/main/run_main_module:36:49

Node.js v22.23.5
=== type surprises ===
53 2
0.30000000000000004
12 NaN
object true
=== clean up ===
temp folder removed: True
**********************
Windows PowerShell transcript end
End time: 20261215104436
**********************
