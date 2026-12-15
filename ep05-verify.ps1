# ep05-verify.ps1 - runs the episode 5 (environment variables and PATH) commands on a real
# Windows runner and prints what they really do. No output here is written by hand.
$ErrorActionPreference = 'Continue'

Write-Output '=== read a variable ==='
$env:USERNAME

Write-Output '=== the whole PATH in one line ==='
$env:PATH

Write-Output '=== PATH split at the semicolons ==='
$env:PATH -split ";"

Write-Output '=== temporary change ==='
$env:MY_VAR = "hello"
$env:MY_VAR

Write-Output '=== permanent change for the account ==='
[Environment]::SetEnvironmentVariable("MY_VAR", "hello", "User")
Write-Output 'value now visible in this window:'
$env:MY_VAR
Write-Output 'value stored for the account:'
[Environment]::GetEnvironmentVariable("MY_VAR", "User")

Write-Output '=== which copy of a command runs ==='
Get-Command git
where.exe git
Get-Command node

Write-Output '=== add a folder to PATH safely ==='
$old = [Environment]::GetEnvironmentVariable("Path", "User")
Write-Output ("user PATH before: " + $old)
$new = $old + ";C:\Tools\mytool"
[Environment]::SetEnvironmentVariable("Path", $new, "User")
Write-Output ("user PATH after: " + [Environment]::GetEnvironmentVariable("Path", "User"))

Write-Output '=== the old command that cuts the value (why we do not use it) ==='
Get-Command setx | Select-Object Name, Source | Format-Table -AutoSize | Out-String

Write-Output '=== clean up what this run created ==='
[Environment]::SetEnvironmentVariable("MY_VAR", $null, "User")
[Environment]::SetEnvironmentVariable("Path", $old, "User")
[Environment]::SetEnvironmentVariable("MY_VAR", $null, "Process")
Write-Output ("user PATH restored: " + ([Environment]::GetEnvironmentVariable("Path", "User") -eq $old))
