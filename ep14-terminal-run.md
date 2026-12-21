**********************
Windows PowerShell transcript start
Start time: 20261221132139
Username: runnervm4wwbs\runneradmin
RunAs User: runnervm4wwbs\runneradmin
Configuration Name: 
Machine: runnervm4wwbs (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\6e31354a-05bd-4176-80dd-090d39461400.ps1'
Process ID: 8188
PSVersion: 5.1.20348.6016
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.6016
BuildVersion: 10.0.20348.6016
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep14-transcript.txt
=== the tool we are using ===
v22.24.0
=== step 1: a file that exports, a file that imports ===
5 6 3.14
=== step 2: try, catch and finally ===
5
خطأ: Error - مش بنقسم على صفر
خلصنا
=== step 3: a custom error type ===
5
خطأ: Error - مش بنقسم على صفر
خلصنا
ValidationError - القيمة غلط في الحقل: email
true true
=== step 4: the error from a bad JSON parse ===
5
خطأ: Error - مش بنقسم على صفر
خلصنا
ValidationError - القيمة غلط في الحقل: email
true true
SyntaxError - Expected property name or '}' in JSON at position 1 (line 1 column 2)
=== what the error file looks like at the end ===
function divide(a, b) {
  if (b === 0) throw new Error("مش بنقسم على صفر")
  return a / b
}

try {
  console.log(divide(10, 2))
  console.log(divide(10, 0))
} catch (e) {
  console.log("خطأ:", e.name, "-", e.message)
} finally {
  console.log("خلصنا")
}

class ValidationError extends Error {
  constructor(field) {
    super(`القيمة غلط في الحقل: ${field}`)
    this.name = "ValidationError"
  }
}

try {
  throw new ValidationError("email")
} catch (e) {
  console.log(e.name, "-", e.message)
  console.log(e instanceof ValidationError, e instanceof Error)
}

try {
  JSON.parse("{name: 1}")
} catch (e) {
  console.log(e.name, "-", e.message)
}
**********************
Windows PowerShell transcript end
End time: 20261221132142
**********************
