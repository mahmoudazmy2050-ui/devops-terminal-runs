# Episode 2 verification run: VS Code commands on real Windows, real PowerShell 5.1.
# Pure ASCII on purpose: PowerShell 5.1 reads a BOM-less .ps1 as ANSI.
$ErrorActionPreference = 'Continue'
try { [System.Threading.Thread]::CurrentThread.CurrentCulture = 'ar-EG' } catch { }
chcp 65001 | Out-Null
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }
$OutputEncoding = New-Object System.Text.UTF8Encoding($false)

function Show([string]$label, [scriptblock]$sb) {
    Write-Output "=== BEGIN $label"
    try {
        $out = & $sb 2>&1
        if ($null -ne $out) { $out | Out-String -Stream -Width 200 | ForEach-Object { Write-Output $_ } }
    }
    catch { Write-Output ("ERROR: " + $_.Exception.Message) }
    Write-Output "=== END $label"
}

Set-Location 'C:\Users\You\devops'
Show 'where-code'      { Get-Command code | Select-Object -ExpandProperty Source }
Show 'code-dot'        { code . }
Start-Sleep -Seconds 8
Show 'code-hello'      { code notes\hello.txt }
Start-Sleep -Seconds 5
Show 'ext-prettier'    { code --install-extension esbenp.prettier-vscode }
Show 'ext-eslint'      { code --install-extension dbaeumer.vscode-eslint }
Show 'ext-icons'       { code --install-extension PKief.material-icon-theme }
Show 'ext-gitlens'     { code --install-extension eamodio.gitlens }
Show 'ext-thunder'     { code --install-extension rangav.vscode-thunder-client }
Show 'ext-list'        { code --list-extensions }
Show 'cmd-ver'         { cmd /c ver }
Write-Output "=== BEGIN environment"
Write-Output ("PSVersion: " + $PSVersionTable.PSVersion.ToString())
Write-Output ("OS: " + (Get-CimInstance Win32_OperatingSystem).Caption)
Write-Output ("Working folder: " + (Get-Location).Path)
Write-Output ("code version: " + ((code --version) -join ' / '))
Write-Output "=== END environment"
exit 0
