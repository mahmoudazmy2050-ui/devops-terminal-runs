# Episode 1 verification run, v4. Real Windows, real PowerShell 5.1, real cmd.
# Every output line in the episode comes from this run.
# v4: one Show per typed command; the folder layout matches the beats exactly
#     (devops is created from C:\Users\You, so it lives at C:\Users\You\devops\notes);
#     commands are typed relative, as the episode shows them.
# Pure ASCII on purpose: PowerShell 5.1 reads a BOM-less .ps1 as ANSI.
$ErrorActionPreference = 'Continue'

try { [System.Threading.Thread]::CurrentThread.CurrentCulture = 'ar-EG' } catch { }
chcp 65001 | Out-Null
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }
$OutputEncoding = New-Object System.Text.UTF8Encoding($false)

# 0645 0631 062D 0628 0627 (space) 0628 0627 0644 0645 0633 0627 0631
$arabic = -join ([int[]](0x0645,0x0631,0x062D,0x0628,0x0627,0x0020,0x0628,0x0627,0x0644,0x0645,0x0633,0x0627,0x0631) | ForEach-Object { [char]$_ })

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

Set-Location 'C:\Users\You'

# the two opening banners, from the home folder
Show 'cmd-banner'         { cmd /c ver }
Show 'ps-banner'          { cmd /c "echo. | powershell -NoProfile" }

Show 'pwd'                { pwd }
Show 'ls'                 { ls }
Show 'cd-documents'       { cd "C:\Users\You\Documents" }
Show 'pwd-documents'      { pwd }
Show 'cd-up'              { cd .. }
Show 'pwd-home'           { pwd }
Show 'mkdir-devops'       { mkdir devops }
Show 'cd-devops'          { cd devops }
Show 'pwd-devops'         { pwd }
Show 'mkdir-notes'        { mkdir notes }
Show 'cd-notes'           { cd notes }
Show 'pwd-notes'          { pwd }
Show 'new-item-hello'     { New-Item hello.txt -ItemType File }
Show 'set-content-hello'  { Set-Content hello.txt $arabic -Encoding UTF8 }
Show 'get-content'        { Get-Content hello.txt }
Show 'get-help'           { Get-Help Get-Content }
Show 'get-help-examples'  { Get-Help Get-Content -Examples }
Show 'get-alias'          { Get-Alias }
Show 'cmd-dir'            { cmd /c "chcp 65001 >nul & dir" }
Show 'cmd-type'           { cmd /c "chcp 65001 >nul & type hello.txt" }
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
exit 0
