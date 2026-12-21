**********************
Windows PowerShell transcript start
Start time: 20261221120200
Username: runnervm4wwbs\runneradmin
RunAs User: runnervm4wwbs\runneradmin
Configuration Name: 
Machine: runnervm4wwbs (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\d64d31fb-899a-478c-92b0-6ac73f6c5dd6.ps1'
Process ID: 2536
PSVersion: 5.1.20348.6016
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.6016
BuildVersion: 10.0.20348.6016
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep12-transcript.txt
=== the tool we are using ===
v22.24.0
=== step 1: create, push, pop, shift, unshift ===
تفاح 3
[ 'تفاح', 'موز', 'برتقال', 'عنب' ]
عنب تفاح [ 'موز', 'برتقال' ]
[ 'مانجو', 'موز', 'برتقال' ]
=== step 2: map, filter, reduce ===
تفاح 3
[ 'تفاح', 'موز', 'برتقال', 'عنب' ]
عنب تفاح [ 'موز', 'برتقال' ]
[ 'مانجو', 'موز', 'برتقال' ]
[ 10, 4, 16, 2, 18 ]
[ 5, 8, 9 ]
25
=== step 3: find, findIndex, includes, and sort with and without a comparator ===
تفاح 3
[ 'تفاح', 'موز', 'برتقال', 'عنب' ]
عنب تفاح [ 'موز', 'برتقال' ]
[ 'مانجو', 'موز', 'برتقال' ]
[ 10, 4, 16, 2, 18 ]
[ 5, 8, 9 ]
25
8 2 true
[ 1, 2, 5, 8, 9 ]
[ 1, 10, 9 ]
[ 1, 9, 10 ]
=== step 4: slice, forEach, destructuring, join and split ===
تفاح 3
[ 'تفاح', 'موز', 'برتقال', 'عنب' ]
عنب تفاح [ 'موز', 'برتقال' ]
[ 'مانجو', 'موز', 'برتقال' ]
[ 10, 4, 16, 2, 18 ]
[ 5, 8, 9 ]
25
8 2 true
[ 1, 2, 5, 8, 9 ]
[ 1, 10, 9 ]
[ 1, 9, 10 ]
[ 2, 8 ] [ 5, 2, 8, 1, 9 ]
0 5
1 2
2 8
3 1
4 9
5 [ 2, 8, 1, 9 ]
5 - 2 - 8 - 1 - 9 [ 'a', 'b', 'c' ]
=== the file as it ended ===
const fruits = ["تفاح", "موز", "برتقال"]
console.log(fruits[0], fruits.length)
fruits.push("عنب")
console.log(fruits)
console.log(fruits.pop(), fruits.shift(), fruits)
fruits.unshift("مانجو")
console.log(fruits)

const nums = [5, 2, 8, 1, 9]
console.log(nums.map(n => n * 2))
console.log(nums.filter(n => n > 4))
console.log(nums.reduce((a, b) => a + b, 0))

console.log(nums.find(n => n > 5), nums.findIndex(n => n > 5), nums.includes(8))
console.log([...nums].sort((a, b) => a - b))
console.log([10, 9, 1].sort())
console.log([10, 9, 1].sort((a, b) => a - b))

console.log(nums.slice(1, 3), nums)
nums.forEach((n, i) => console.log(i, n))
const [first, ...rest] = nums
console.log(first, rest)
console.log(nums.join(" - "), "a,b,c".split(","))
=== clean up ===
temp folder removed: True
**********************
Windows PowerShell transcript end
End time: 20261221120202
**********************
