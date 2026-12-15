**********************
Windows PowerShell transcript start
Start time: 20261215100221
Username: runnervm7itno\runneradmin
RunAs User: runnervm7itno\runneradmin
Configuration Name: 
Machine: runnervm7itno (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\e87ff6f9-e582-4c1b-86bb-f65207ebc2c5.ps1'
Process ID: 1096
PSVersion: 5.1.20348.5773
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.5773
BuildVersion: 10.0.20348.5773
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep06-transcript.txt
=== versions ===
v22.23.5
10.9.9
=== first node script ===
hello v22.23.5
=== npm: package.json and one library ===
Wrote to D:\a\_temp\ep06\hello-node\package.json:

{
  "name": "hello-node",
  "version": "1.0.0",
  "description": "",
  "main": "index.js",
  "scripts": {
    "test": "echo \"Error: no test specified\" && exit 1"
  },
  "keywords": [],
  "author": "",
  "license": "ISC"
}




added 1 package, and audited 2 packages in 1s

found 0 vulnerabilities

node_modules     
index.js         
package-lock.json
package.json
2026
=== pnpm ===
node.exe : ! Corepack is about to download https://registry.npmjs.org/pnpm/-/pnpm-12.29.0.tgz
At C:\Program Files\nodejs\pnpm.ps1:16 char:5
+     & "$basedir/node$exe"  "$basedir/node_modules/corepack/dist/pnpm. ...
+     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (! Corepack is a...npm-12.29.0.tgz:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError
node.exe : ! Corepack is about to download https://registry.npmjs.org/pnpm/-/pnpm-12.29.0.tgz
At C:\Program Files\nodejs\pnpm.ps1:16 char:5
+     & "$basedir/node$exe"  "$basedir/node_modules/corepack/dist/pnpm. ...
+     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (! Corepack is a...npm-12.29.0.tgz:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

Downloading the pnpm 12.29.0 binary for win32-x64...
Downloading the pnpm 12.29.0 binary for win32-x64...
12.29.0
Wrote to D:\a\_temp\ep06\hello-pnpm\package.json

{
  "name": "hello-pnpm",
  "version": "1.0.0",
  "description": "",
  "main": "index.js",
  "scripts": {
    "test": "echo \"Error: no test specified\" && exit 1"
  },
  "keywords": [],
  "author": "",
  "license": "ISC",
  "devEngines": {
    "packageManager": {
      "name": "pnpm",
      "version": "12.29.0",
      "onFail": "download"
    }
  },
  "packageManager": "pnpm@12.29.0",
  "type": "module"
}
Progress: resolved 0, reused 0, downloaded 1, added 0
Packages are hard linked from the content-addressable store to the virtual store.
  Content-addressable store is at: D:\.pnpm-store\v11
  Virtual store is at:             node_modules/.pnpm
Progress: resolved 1, reused 0, downloaded 1, added 1, done
Packages: +1 (100% downloaded)
↓

dependencies:
+ dayjs 1.11.23

Done in 214ms using pnpm v12.29.0

node_modules  
package.json  
pnpm-lock.yaml
=== clean up ===

temp folder removed: True
pnpm still on the machine: False
**********************
Windows PowerShell transcript end
End time: 20261215100242
**********************
