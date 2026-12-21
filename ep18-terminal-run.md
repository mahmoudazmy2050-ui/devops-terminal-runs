**********************
Windows PowerShell transcript start
Start time: 20261221151033
Username: runnervm4wwbs\runneradmin
RunAs User: runnervm4wwbs\runneradmin
Configuration Name: 
Machine: runnervm4wwbs (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\0eee95ab-db01-49a5-a136-2637e0f50fcb.ps1'
Process ID: 5976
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
[main (root-commit) c8a6a49] إضافة ملف التشغيل
 2 files changed, 2 insertions(+)
 create mode 100644 README.md
 create mode 100644 app.js
main
=== step 1: a new branch and work on it ===
[feature/login 2bf132c] شاشة الدخول
 2 files changed, 2 insertions(+), 1 deletion(-)
 create mode 100644 login.txt
feature/login
=== step 2: back on main, edit the same line ===
[main b8ea13b] تعديل رسالة الترحيب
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
[main b6b3fe3] حل التعارض: دمج شاشة الدخول مع رسالة الترحيب
*   b6b3fe3 حل التعارض: دمج شاشة الدخول مع رسالة الترحيب
|\
| * 2bf132c شاشة الدخول
* | b8ea13b تعديل رسالة الترحيب
|/
* c8a6a49 إضافة ملف التشغيل
=== step 5: a second branch for rebase ===
[feature/footer 2342583] إضافة الفوتر
 1 file changed, 1 insertion(+)
 create mode 100644 footer.txt
[main 50a5694] إضافة الهيدر
 1 file changed, 1 insertion(+)
 create mode 100644 header.txt
* 1ef93e8 إضافة الفوتر
* 50a5694 إضافة الهيدر
*   b6b3fe3 حل التعارض: دمج شاشة الدخول مع رسالة الترحيب
|\
| * 2bf132c شاشة الدخول
* | b8ea13b تعديل رسالة الترحيب
|/
* c8a6a49 إضافة ملف التشغيل
=== the same log on main, to show the difference ===
* 1ef93e8 إضافة الفوتر
* 50a5694 إضافة الهيدر
*   b6b3fe3 حل التعارض: دمج شاشة الدخول مع رسالة الترحيب
|\
| * 2bf132c شاشة الدخول
* | b8ea13b تعديل رسالة الترحيب
|/
* c8a6a49 إضافة ملف التشغيل
**********************
Windows PowerShell transcript end
End time: 20261221151035
**********************
