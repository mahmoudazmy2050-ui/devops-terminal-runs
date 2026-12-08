# Episode 4 verification run: SSH keys on real Windows PowerShell 5.1.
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
$tmp = Join-Path $env:TEMP ("dc-ep04-" + [guid]::NewGuid().ToString('N').Substring(0,6))
New-Item -ItemType Directory -Path $tmp | Out-Null
$key = Join-Path $tmp 'id_ed25519'
try {
    Show 'ssh-version' { ssh -V 2>&1 }

    Show 'keygen-interactive' {
        $answers = "$key`n`n`n"
        $answers | ssh-keygen -t ed25519 -C "you@example.com" 2>&1
    }

    Show 'pubkey-show' { Get-Content "$key.pub" }

    Show 'fingerprint' { ssh-keygen -lf "$key.pub" 2>&1 }

    Show 'agent-state' { Get-Service ssh-agent | Select-Object Name, Status, StartType | Format-Table -AutoSize | Out-String -Width 200 }

    Show 'agent-autostart' {
        Get-Service ssh-agent | Set-Service -StartupType Automatic 2>&1
        (Get-Service ssh-agent).StartType
    }

    Show 'agent-start' {
        Start-Service ssh-agent 2>&1
        (Get-Service ssh-agent).Status
    }

    Show 'agent-add' { ssh-add $key 2>&1 }

    Show 'agent-list' { ssh-add -l 2>&1 }

    Show 'clipboard' {
        Get-Content "$key.pub" | Set-Clipboard 2>&1
        Write-Output "public key copied to clipboard"
    }

    Show 'ssh-test' { ssh -o StrictHostKeyChecking=accept-new -o BatchMode=yes -T git@github.com 2>&1; Write-Output ("exit code: " + $LASTEXITCODE) }

    $repo = Join-Path $tmp 'git-playground'
    New-Item -ItemType Directory -Path $repo | Out-Null
    Set-Location $repo
    Show 'git-init' { git init 2>&1 }
    Show 'remote-set' { git remote add origin https://github.com/YOUR-USERNAME/git-playground.git 2>&1; Write-Output "origin added" }
    Show 'remote-set-url' { git remote set-url origin git@github.com:YOUR-USERNAME/git-playground.git 2>&1; Write-Output "origin switched to SSH" }
    Show 'remote-v' { git remote -v }

    Write-Output "=== BEGIN environment"
    Write-Output ("PSVersion: " + $PSVersionTable.PSVersion.ToString())
    Write-Output ("Working folder: " + (Get-Location).Path)
    Write-Output "=== END environment"
}
finally {
    Set-Location $here
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
exit 0
