# Episode 1 verification run, v3.
# Real Windows, real PowerShell 5.1, real cmd. Every output line in the episode
# comes from this run.
#
# v3 fixes from run #4:
#  - the UI culture stays en-US so Get-Help can find the help content that
#    Update-Help installs (ar-EG UI culture made Get-Help report missing help
#    files); the date culture stays ar-EG, so Arabic month/day markers remain;
#  - Show formats its block through Out-String, so ls and Get-Alias print their
#    tables instead of a property dump.
#
# v2 fixes from run #3:
#  - every command runs in the folder the episode shows (...\Documents\devops\notes),
#    so hello.txt is created and read in the same place;
#  - help content is installed first, so Get-Help prints the real help page;
#  - Show no longer merges the error stream into the output stream, so ls keeps
#    its table format and errors do not print twice.
#
# This file is deliberately pure ASCII: Windows PowerShell 5.1 reads a .ps1
# without a BOM as ANSI, which mangles any Arabic written directly in it.
$ErrorActionPreference = 'Continue'

try { [System.Threading.Thread]::CurrentThread.CurrentCulture = 'ar-EG' } catch { }
chcp 65001 | Out-Null
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }
$OutputEncoding = New-Object System.Text.UTF8Encoding($false)

# "marhaba belmasar" written the way the episode writes it, from code points:
# 0645 0631 062D 0628 0627 (space) 0628 0627 0644 0645 0633 0627 0631
$arabic = -join ([int[]](0x0645,0x0631,0x062D,0x0628,0x0627,0x0020,0x0628,0x0627,0x0644,0x0645,0x0633,0x0627,0x0631) | ForEach-Object { [char]$_ })

# Help content is not installed on a bare runner image; install it so the
# Get-Help beats show the real help page instead of the internal property dump.
try {
    Update-Help -Module Microsoft.PowerShell.Management -Force -ErrorAction Stop
    Write-Output "HELP: content installed"
} catch {
    Write-Output ("HELP: update failed - " + $_.Exception.Message)
}

function Show([string]$label, [scriptblock]$sb) {
    Write-Output "=== BEGIN $label"
    try {
        $out = & $sb
        if ($null -ne $out) { $out | Out-String -Stream -Width 200 | ForEach-Object { Write-Output $_ } }
    }
    catch { Write-Output ("ERROR: " + $_.Exception.Message) }
    Write-Output "=== END $label"
}

# The one folder every file command below reads and writes.
$NOTES = 'C:\Users\You\Documents\devops\notes'
$F     = 'C:\Users\You\Documents\devops\notes\hello.txt'

Set-Location 'C:\Users\You'

Show 'pwd'                { pwd }
Show 'ls'                 { ls }
Show 'cd-documents'       { cd "C:\Users\You\Documents"; pwd }
Show 'cd-up'              { cd ..; pwd }
Show 'mkdir-devops'       { cd "C:\Users\You\Documents"; mkdir devops; cd devops; pwd }
Show 'mkdir-notes'        { mkdir notes; cd notes; pwd }
# from here on the shell is in C:\Users\You\Documents\devops\notes, the folder
# the episode's prompt shows, and every command is relative to it.
Show 'new-item-hello'     { Set-Location $NOTES; New-Item $F -ItemType File }
Show 'set-content-hello'  { Set-Location $NOTES; Set-Content $F $arabic -Encoding UTF8; Get-Content $F }
Show 'get-help'           { Set-Location $NOTES; Get-Help Get-Content }
Show 'get-help-examples'  { Set-Location $NOTES; Get-Help Get-Content -Examples }
Show 'get-alias'          { Set-Location $NOTES; Get-Alias }
Show 'cmd-dir'            { Set-Location $NOTES; cmd /c "chcp 65001 >nul & dir" }
Show 'cmd-type'           { Set-Location $NOTES; cmd /c "chcp 65001 >nul & type hello.txt" }
Show 'get-content'        { Set-Location $NOTES; Get-Content $F }

Show 'cmd-banner'         { Set-Location $NOTES; cmd /c ver }
Show 'ps-banner'          { Set-Location $NOTES; cmd /c "echo. | powershell -NoProfile" }
Show 'ps-version'         { powershell -NoProfile -Command '$PSVersionTable.PSVersion.ToString()' }

Write-Output "=== BEGIN environment"
Write-Output ("PSVersion: " + $PSVersionTable.PSVersion.ToString())
Write-Output ("OS: " + (Get-CimInstance Win32_OperatingSystem).Caption)
Write-Output ("Culture: " + [System.Threading.Thread]::CurrentThread.CurrentCulture.Name)
Write-Output ("ConsoleWidth: " + $Host.UI.RawUI.BufferSize.Width)
Write-Output ("ConsoleEncoding: " + [Console]::OutputEncoding.WebName)
Write-Output ("ANSI codepage: " + (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Nls\CodePage').ACP)
Write-Output ("OEM codepage: " + (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Nls\CodePage').OEMCP)
Write-Output ("Arabic string length: " + $arabic.Length)
Write-Output ("Working folder: " + (Get-Location).Path)
Write-Output "=== END environment"

# A native command that reports a non-zero exit would otherwise fail the whole
# step; the transcript is what matters here.
exit 0
