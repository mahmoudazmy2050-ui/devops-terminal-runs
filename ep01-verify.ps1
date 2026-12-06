# Episode 1 verification run. Real Windows, real PowerShell 5.1, real cmd.
# The session is put into Arabic culture and UTF-8 console so the Arabic line comes
# out the way an Arabic Windows shows it, instead of question marks.
$ErrorActionPreference = 'Continue'

try { [System.Threading.Thread]::CurrentThread.CurrentCulture = 'ar-EG' } catch {}
try { [System.Threading.Thread]::CurrentThread.CurrentUICulture = 'ar-EG' } catch {}
chcp 65001 | Out-Null
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch {}
$OutputEncoding = New-Object System.Text.UTF8Encoding($false)

function Show([string]$label, [scriptblock]$sb) {
    Write-Output "=== BEGIN $label"
    try { & $sb 2>&1 | ForEach-Object { Write-Output $_ } }
    catch { Write-Output ("ERROR: " + $_.Exception.Message) }
    Write-Output "=== END $label"
}

Set-Location 'C:\Users\You'
Show 'pwd'                { pwd }
Show 'ls'                 { ls }
Show 'cd-documents'       { cd "C:\Users\You\Documents"; pwd }
Show 'cd-up'              { cd ..; pwd }
Show 'mkdir-devops'       { cd "C:\Users\You\Documents"; mkdir devops; cd devops; pwd }
Show 'mkdir-notes'        { mkdir notes; cd notes; pwd }
Show 'new-item-hello'     { New-Item hello.txt -ItemType File }
Show 'set-content-hello'  { Set-Content hello.txt "مرحبا بالمسار" -Encoding UTF8; Get-Content hello.txt }
Show 'get-help'           { Get-Help Get-Content }
Show 'get-help-examples'  { Get-Help Get-Content -Examples }
Show 'get-alias'          { Get-Alias }
Show 'cmd-dir'            { cmd /c "chcp 65001 >nul && cd /d C:\Users\You\Documents\devops && dir" }
Show 'cmd-type'           { cmd /c "chcp 65001 >nul && cd /d C:\Users\You\Documents\devops && type hello.txt" }
Show 'get-content'        { Get-Content C:\Users\You\Documents\devops\hello.txt }

Show 'cmd-banner'         { cmd /c ver }
Show 'ps-banner'          { cmd /c "echo. | powershell -NoProfile" }
Show 'ps-version'         { powershell -NoProfile -Command '$PSVersionTable.PSVersion.ToString()' }
Show 'wt-banner'          { cmd /c "where wt" }

Write-Output "=== BEGIN environment"
Write-Output ("PSVersion: " + $PSVersionTable.PSVersion.ToString())
Write-Output ("OS: " + (Get-CimInstance Win32_OperatingSystem).Caption)
Write-Output ("Culture: " + [System.Threading.Thread]::CurrentThread.CurrentCulture.Name)
Write-Output ("ConsoleWidth: " + $Host.UI.RawUI.BufferSize.Width)
Write-Output ("ConsoleEncoding: " + [Console]::OutputEncoding.WebName)
Write-Output ("ANSI codepage: " + (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Nls\CodePage').ACP)
Write-Output ("OEM codepage: " + (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Nls\CodePage').OEMCP)
Write-Output "=== END environment"
