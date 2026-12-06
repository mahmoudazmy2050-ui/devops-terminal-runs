# Episode 3 verification run: git on real Windows PowerShell 5.1.
# Pure ASCII on purpose: PowerShell 5.1 reads a BOM-less .ps1 as ANSI.
$ErrorActionPreference = 'Continue'
chcp 65001 | Out-Null
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }
$OutputEncoding = New-Object System.Text.UTF8Encoding($false)

function Show([string]$label, [scriptblock]$sb) {
    Write-Output "=== BEGIN $label"
    try {
        $out = & $sb
        if ($null -ne $out) { $out | Out-String -Stream -Width 200 | ForEach-Object { Write-Output $_ } }
    }
    catch { Write-Output ("ERROR: " + $_.Exception.Message) }
    Write-Output "=== END $label"
}

$here = (Get-Location).Path
$tmp = Join-Path $env:TEMP ("dc-ep03-" + [guid]::NewGuid().ToString('N').Substring(0,6))
New-Item -ItemType Directory -Path $tmp | Out-Null
try {
    Show 'git-version'   { git --version }
    Show 'config-name'   { git config --global user.name "Your Name"; Write-Output "user.name set" }
    Show 'config-email'  { git config --global user.email "you@example.com"; Write-Output "user.email set" }
    Show 'config-branch' { git config --global init.defaultBranch main; Write-Output "init.defaultBranch set" }
    Show 'config-list'   { git config --global --list }
    Set-Location $tmp
    Show 'mkdir-repo'    { New-Item -ItemType Directory git-playground | Out-Null; Write-Output "folder created" }
    Set-Location git-playground
    Show 'git-init'      { git init }
    Show 'readme'        { Set-Content README.md "# playground"; Write-Output "README.md written" }
    Show 'git-status1'   { git status }
    Show 'git-add'       { git add README.md; Write-Output "README.md staged" }
    Show 'git-commit1'   { git commit -m "feat: initial commit" }
    Show 'git-log1'      { git log --oneline }
    Show 'gitignore'     { Set-Content .gitignore "node_modules/", ".env", "dist/", "*.log"; Write-Output ".gitignore written" }
    Show 'git-add-ignore'{ git add .gitignore; Write-Output ".gitignore staged" }
    Show 'git-commit2'   { git commit -m "chore: add gitignore" }
    Show 'git-remote'    { git remote add origin https://github.com/YOUR-USERNAME/git-playground.git; Write-Output "origin added" }
    Show 'git-branch'    { git branch -M main; Write-Output "branch main" }
    Show 'git-remote-v'  { git remote -v }
    Show 'git-status2'   { git status }
    Show 'git-log2'      { git log --oneline }
    Write-Output "=== BEGIN environment"
    Write-Output ("PSVersion: " + $PSVersionTable.PSVersion.ToString())
    Write-Output ("Working folder: " + (Get-Location).Path)
    Write-Output "=== END environment"
}
finally {
    Set-Location $here
    git config --global --unset user.name 2>$null
    git config --global --unset user.email 2>$null
    git config --global --unset init.defaultBranch 2>$null
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
exit 0
