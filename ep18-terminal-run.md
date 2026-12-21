**********************
Windows PowerShell transcript start
Start time: 20261221151527
Username: runnervm4wwbs\runneradmin
RunAs User: runnervm4wwbs\runneradmin
Configuration Name: 
Machine: runnervm4wwbs (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\b540229d-9445-4fcc-8e5a-590eacd16ba8.ps1'
Process ID: 2888
PSVersion: 5.1.20348.6016
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.6016
BuildVersion: 10.0.20348.6016
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep18-transcript.txt
=== the tool we are using ===
git version 2.56.1.windows.2
=== setup: a repository with one commit ===
Initialized empty Git repository in D:/a/_temp/ep18/branchdemo/.git/
[main (root-commit) 080e2e2] إضافة ملف التشغيل
 2 files changed, 2 insertions(+)
 create mode 100644 README.md
 create mode 100644 app.js
main
=== step 1: a new branch and work on it ===
git : Switched to a new branch 'feature/login'
At D:\a\devops-terminal-runs\devops-terminal-runs\ep18-verify.ps1:27 char:1
+ git switch -c feature/login 2>&1 | Out-String -Stream
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (Switched to a new branch 'feature/login':String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

[feature/login b78819e] شاشة الدخول
 2 files changed, 2 insertions(+), 1 deletion(-)
 create mode 100644 login.txt
feature/login
=== step 2: back on main, edit the same line ===
git : Switched to branch 'main'
At D:\a\devops-terminal-runs\devops-terminal-runs\ep18-verify.ps1:35 char:1
+ git switch main 2>&1 | Out-String -Stream
+ ~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (Switched to branch 'main':String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

[main 1616642] تعديل رسالة الترحيب
 1 file changed, 1 insertion(+), 1 deletion(-)
=== step 3: merge stops on a conflict ===
Auto-merging app.js
CONFLICT (content): Merge conflict in app.js
Automatic merge failed; fix conflicts and then commit the result.
UU app.js
A  login.txt
=== the conflict markers inside app.js ===
<<<<<<< HEAD
﻿console.log("رسالة الترحيب")
=======
﻿console.log("شاشة الدخول")
>>>>>>> feature/login
=== step 4: resolve, add, commit, and read the graph ===
[main c8c0b08] حل التعارض: دمج شاشة الدخول مع رسالة الترحيب
*   c8c0b08 حل التعارض: دمج شاشة الدخول مع رسالة الترحيب
|\
| * b78819e شاشة الدخول
* | 1616642 تعديل رسالة الترحيب
|/
* 080e2e2 إضافة ملف التشغيل
=== step 5: a second branch for rebase ===
git : Switched to a new branch 'feature/footer'
At D:\a\devops-terminal-runs\devops-terminal-runs\ep18-verify.ps1:53 char:1
+ git switch -c feature/footer 2>&1 | Out-String -Stream
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (Switched to a n...feature/footer':String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

[feature/footer 9340aaa] إضافة الفوتر
 1 file changed, 1 insertion(+)
 create mode 100644 footer.txt
git : Switched to branch 'main'
At D:\a\devops-terminal-runs\devops-terminal-runs\ep18-verify.ps1:57 char:1
+ git switch main 2>&1 | Out-String -Stream
+ ~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (Switched to branch 'main':String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

[main cbe58e3] إضافة الهيدر
 1 file changed, 1 insertion(+)
 create mode 100644 header.txt
git : Switched to branch 'feature/footer'
At D:\a\devops-terminal-runs\devops-terminal-runs\ep18-verify.ps1:61 char:1
+ git switch feature/footer 2>&1 | Out-String -Stream
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (Switched to branch 'feature/footer':String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

git : Rebasing (1/1)
At D:\a\devops-terminal-runs\devops-terminal-runs\ep18-verify.ps1:62 char:1
+ git rebase main 2>&1 | Out-String -Stream
+ ~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (Rebasing (1/1):String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

Successfully rebased and updated refs/heads/feature/footer.
* f141803 إضافة الفوتر
* cbe58e3 إضافة الهيدر
*   c8c0b08 حل التعارض: دمج شاشة الدخول مع رسالة الترحيب
|\
| * b78819e شاشة الدخول
* | 1616642 تعديل رسالة الترحيب
|/
* 080e2e2 إضافة ملف التشغيل
=== the same log on main, to show the difference ===
git : Switched to branch 'main'
At D:\a\devops-terminal-runs\devops-terminal-runs\ep18-verify.ps1:66 char:1
+ git switch main 2>&1 | Out-String -Stream
+ ~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : NotSpecified: (Switched to branch 'main':String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError

* f141803 إضافة الفوتر
* cbe58e3 إضافة الهيدر
*   c8c0b08 حل التعارض: دمج شاشة الدخول مع رسالة الترحيب
|\
| * b78819e شاشة الدخول
* | 1616642 تعديل رسالة الترحيب
|/
* 080e2e2 إضافة ملف التشغيل
**********************
Windows PowerShell transcript end
End time: 20261221151528
**********************
