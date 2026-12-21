**********************
Windows PowerShell transcript start
Start time: 20261221154743
Username: runnervm4wwbs\runneradmin
RunAs User: runnervm4wwbs\runneradmin
Configuration Name: 
Machine: runnervm4wwbs (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\e312307b-b1f5-48a2-8fd7-a328012d9cfe.ps1'
Process ID: 1516
PSVersion: 5.1.20348.6016
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.6016
BuildVersion: 10.0.20348.6016
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep19-transcript.txt
=== the tool we are using ===
git version 2.56.1.windows.2
=== setup: a repository with three commits on one file ===
Initialized empty Git repository in D:/a/_temp/ep19/logdemo/.git/
[main (root-commit) 8f1c1a5] أول نسخة: ملاحظات
 1 file changed, 2 insertions(+)
 create mode 100644 notes.txt
[main 1014d1a] إضافة سطر تالت
 1 file changed, 1 insertion(+)
[main b6d105e] إضافة سطر رابع
 1 file changed, 1 insertion(+)
=== step 1: the difference before committing ===
diff --git a/notes.txt b/notes.txt
index b49a39b..ee8d812 100644
--- a/notes.txt
+++ b/notes.txt
@@ -2,3 +2,4 @@
 line 2
 line 3
 line 4
+line 5
diff --git a/notes.txt b/notes.txt
index b49a39b..ee8d812 100644
--- a/notes.txt
+++ b/notes.txt
@@ -2,3 +2,4 @@
 line 2
 line 3
 line 4
+line 5
=== step 2: the log with stats ===
[main 0e41c55] إضافة سطر خامس
 1 file changed, 1 insertion(+)
0e41c55 إضافة سطر خامس
 notes.txt | 1 +
 1 file changed, 1 insertion(+)
b6d105e إضافة سطر رابع
 notes.txt | 1 +
 1 file changed, 1 insertion(+)
1014d1a إضافة سطر تالت
 notes.txt | 1 +
 1 file changed, 1 insertion(+)
8f1c1a5 أول نسخة: ملاحظات
 notes.txt | 2 ++
 1 file changed, 2 insertions(+)
=== step 3: the three kinds of reset ===
M  notes.txt
Unstaged changes after reset:
M	notes.txt
 M notes.txt
HEAD is now at b6d105e إضافة سطر رابع
b6d105e إضافة سطر رابع
1014d1a إضافة سطر تالت
8f1c1a5 أول نسخة: ملاحظات
=== step 4: the safe undo ===
[main 21394b1] إضافة سطر خامس
 1 file changed, 1 insertion(+)
[main 754d016] Revert "إضافة سطر خامس"
 Date: Mon Dec 21 15:47:44 2026 +0000
 1 file changed, 1 deletion(-)
754d016 Revert "إضافة سطر خامس"
21394b1 إضافة سطر خامس
b6d105e إضافة سطر رابع
1014d1a إضافة سطر تالت
8f1c1a5 أول نسخة: ملاحظات
line 1
line 2
line 3
line 4
=== step 5: stash and bring it back ===
Saved working directory and index state WIP on main: 754d016 Revert "إضافة سطر خامس"
stash@{0}: WIP on main: 754d016 Revert "إضافة سطر خامس"
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   notes.txt

no changes added to commit (use "git add" and/or "git commit -a")
Dropped refs/stash@{0} (78be6d26a28a75e506e6f2d3699e3f38c6c98e29)
 M notes.txt
**********************
Windows PowerShell transcript end
End time: 20261221154744
**********************
