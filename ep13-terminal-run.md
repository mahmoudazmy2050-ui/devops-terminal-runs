**********************
Windows PowerShell transcript start
Start time: 20261221125645
Username: runnervm4wwbs\runneradmin
RunAs User: runnervm4wwbs\runneradmin
Configuration Name: 
Machine: runnervm4wwbs (Microsoft Windows NT 10.0.20348.0)
Host Application: C:\Windows\System32\WindowsPowerShell\v1.0\powershell.EXE -command . 'D:\a\_temp\19096a90-3816-4331-bd5f-72a941ba24df.ps1'
Process ID: 8044
PSVersion: 5.1.20348.6016
PSEdition: Desktop
PSCompatibleVersions: 1.0, 2.0, 3.0, 4.0, 5.0, 5.1.20348.6016
BuildVersion: 10.0.20348.6016
CLRVersion: 4.0.30319.42000
WSManStackVersion: 3.0
PSRemotingProtocolVersion: 2.3
SerializationVersion: 1.1.0.1
**********************
Transcript started, output file is D:\a\_temp\ep13-transcript.txt
=== the tool we are using ===
v22.24.0
structuredClone: function
=== step 1: create an object, dot access and bracket access ===
Sara 30
=== step 2: add, delete, keys, values, entries ===
Sara 30
{ name: 'Sara', skills: [ 'JS', 'Node' ], email: 'sara@example.com' }
[ 'name', 'skills', 'email' ]
[ 'Sara', [ 'JS', 'Node' ], 'sara@example.com' ]
[
  [ 'name', 'Sara' ],
  [ 'skills', [ 'JS', 'Node' ] ],
  [ 'email', 'sara@example.com' ]
]
=== step 3: shallow copy versus deep copy ===
Sara 30
{ name: 'Sara', skills: [ 'JS', 'Node' ], email: 'sara@example.com' }
[ 'name', 'skills', 'email' ]
[ 'Sara', [ 'JS', 'Node' ], 'sara@example.com' ]
[
  [ 'name', 'Sara' ],
  [ 'skills', [ 'JS', 'Node' ] ],
  [ 'email', 'sara@example.com' ]
]
Sara Ali
[ 'JS', 'Node' ] [ 'JS', 'Node', 'Docker' ]
=== step 4: stringify and parse, and what the conversion drops ===
Sara 30
{ name: 'Sara', skills: [ 'JS', 'Node' ], email: 'sara@example.com' }
[ 'name', 'skills', 'email' ]
[ 'Sara', [ 'JS', 'Node' ], 'sara@example.com' ]
[
  [ 'name', 'Sara' ],
  [ 'skills', [ 'JS', 'Node' ] ],
  [ 'email', 'sara@example.com' ]
]
Sara Ali
[ 'JS', 'Node' ] [ 'JS', 'Node', 'Docker' ]
{"name":"Sara","skills":["JS","Node"],"email":"sara@example.com"}
Sara
{"b":1}
=== what the file looks like at the end ===
const user = {
  name: "Sara",
  age: 30,
  skills: ["JS", "Node"],
}
console.log(user.name, user["age"])

user.email = "sara@example.com"
delete user.age
console.log(user)
console.log(Object.keys(user))
console.log(Object.values(user))
console.log(Object.entries(user))

const copy = { ...user, city: "Cairo" }
copy.name = "Ali"
console.log(user.name, copy.name)

const deep = structuredClone(user)
deep.skills.push("Docker")
console.log(user.skills, deep.skills)

const json = JSON.stringify(user)
console.log(json)
console.log(JSON.parse(json).name)
console.log(JSON.stringify({ a: undefined, b: 1, c: () => 1 }))
**********************
Windows PowerShell transcript end
End time: 20261221125647
**********************
