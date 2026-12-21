**********************
Windows PowerShell transcript start
Start time: 20261221143844
Username: runnervm4wwbs\runneradmin
RunAs User: runnervm4wwbs\runneradmin
Configuration Name: 
Machine: runnervm4wwbs (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\5dd125be-eb07-40b4-895b-e77da90523b5.ps1'
Process ID: 3148
PSVersion: 5.1.20348.6016
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.6016
BuildVersion: 10.0.20348.6016
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep17-transcript.txt
=== the tool we are using ===
git version 2.56.1.windows.2
=== step 1: a new repository, identity, status, and the first commit ===
Initialized empty Git repository in D:/a/_temp/ep17/gitdemo/.git/
?? README.md
[main (root-commit) 97aef95] أول كوميت: ملف التعريف
 1 file changed, 1 insertion(+)
 create mode 100644 README.md
=== step 2: a second commit and the short log ===
[main bba6af3] إضافة ملف التشغيل
 1 file changed, 1 insertion(+)
 create mode 100644 app.js
bba6af3 إضافة ملف التشغيل
97aef95 أول كوميت: ملف التعريف
=== step 3: push to a bare remote ===
Initialized empty Git repository in D:/a/_temp/ep17/remote.git/
git : To D:\a\_temp\ep17\remote.git
At D:\a\devops-terminal-runs\devops-terminal-runs\ep17-verify.ps1:34 char:1
+ git push $remote main 2>&1 | Out-String -Stream
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (To D:\a\_temp\ep17\remote.git:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

 * [new branch]      main -> main
=== step 4: clone the remote somewhere else ===
git : Cloning into 'clone1'...
At D:\a\devops-terminal-runs\devops-terminal-runs\ep17-verify.ps1:38 char:1
+ git clone $remote clone1 2>&1 | Out-String -Stream
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (Cloning into 'clone1'...:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

done.
app.js
README.md
=== the log inside the clone ===
bba6af3 إضافة ملف التشغيل
97aef95 أول كوميت: ملف التعريف
**********************
Windows PowerShell transcript end
End time: 20261221143845
**********************
