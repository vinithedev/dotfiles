# Sets up this machine from the files in this repository.
# Usage: powershell -ExecutionPolicy Bypass -File .\install.ps1

$ErrorActionPreference = 'Stop'

function Test-SameFile($First, $Second) {
    (Get-FileHash -LiteralPath $First).Hash -eq (Get-FileHash -LiteralPath $Second).Hash
}

function Install-ClaudeConfig {
    Write-Host "`n[1/6] Claude Code: CLAUDE.md" -ForegroundColor Cyan
    $source = Join-Path $PSScriptRoot '.claude\CLAUDE.md'
    $targetDir = Join-Path $env:USERPROFILE '.claude'
    $target = Join-Path $targetDir 'CLAUDE.md'

    New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
    if (Test-Path -LiteralPath $target) {
        if (Test-SameFile $source $target) {
            Write-Host 'Already up to date.'
            return
        }
        $backup = "$target.$(Get-Date -Format 'yyyyMMdd-HHmmss').bak"
        Copy-Item -LiteralPath $target -Destination $backup
        Write-Host "Existing file backed up to $backup"
    }
    Copy-Item -LiteralPath $source -Destination $target -Force
    Write-Host "Copied to $target"
}

function Enable-ClassicMenu {
    Write-Host "`n[2/6] Windows: classic context menu" -ForegroundColor Cyan
    & (Join-Path $PSScriptRoot '.windows\enable_classic_menu.bat')
    if ($LASTEXITCODE -ne 0) {
        throw "enable_classic_menu.bat failed with exit code $LASTEXITCODE."
    }
}

function Install-SublimePlugin {
    Write-Host "`n[3/6] Sublime Text: VSCodeColumnSelect" -ForegroundColor Cyan
    $source = Join-Path $PSScriptRoot '.sublime-text\VSCodeColumnSelect'
    $packages = Join-Path $env:APPDATA 'Sublime Text\Packages'
    $target = Join-Path $packages 'VSCodeColumnSelect'

    New-Item -ItemType Directory -Force -Path $target | Out-Null
    Get-ChildItem -LiteralPath $source -Force | Copy-Item -Destination $target -Recurse -Force
    Write-Host "Installed to $target"

    # Remove loose copies from Packages\User, but only if they are identical.
    foreach ($name in 'column_click.py', 'Default.sublime-mousemap') {
        $loose = Join-Path $packages "User\$name"
        if ((Test-Path -LiteralPath $loose) -and (Test-SameFile $loose (Join-Path $source $name))) {
            Remove-Item -LiteralPath $loose
            Write-Host "Removed duplicate $loose"
        }
    }
}

function Disable-GitSafeCrlf {
    Write-Host "`n[4/6] Git: disable safecrlf warnings" -ForegroundColor Cyan
    & (Join-Path $PSScriptRoot '.git-config\disable_safecrlf.bat')
    if ($LASTEXITCODE -ne 0) {
        throw "disable_safecrlf.bat failed with exit code $LASTEXITCODE."
    }
}

function Install-VSCodeExtensions {
    Write-Host "`n[5/6] VS Code: extensions" -ForegroundColor Cyan
    # Fall back to the default install folders in case "code" is not in PATH.
    $code = @(
        (Get-Command code.cmd -ErrorAction SilentlyContinue).Source
        "$env:LOCALAPPDATA\Programs\Microsoft VS Code\bin\code.cmd"
        "$env:ProgramFiles\Microsoft VS Code\bin\code.cmd"
    ) | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -First 1

    if (-not $code) {
        Write-Host 'SKIPPED: VS Code was not found. Install it and run this script again.' -ForegroundColor Yellow
        return
    }

    foreach ($extension in Get-ChildItem -Path (Join-Path $PSScriptRoot '.vscode-extensions\*.vsix')) {
        & $code --install-extension $extension.FullName --force
        if ($LASTEXITCODE -ne 0) {
            throw "Could not install $($extension.Name) (exit code $LASTEXITCODE)."
        }
    }
}

function Show-AllTrayIcons {
    Write-Host "`n[6/6] Windows: always show all tray icons" -ForegroundColor Cyan
    & (Join-Path $PSScriptRoot '.windows\show_all_tray_icons.ps1') -Schedule
}

try {
    Install-ClaudeConfig
    Enable-ClassicMenu
    Install-SublimePlugin
    Disable-GitSafeCrlf
    Install-VSCodeExtensions
    Show-AllTrayIcons
    Write-Host "`nAll done!" -ForegroundColor Green
} catch {
    Write-Host "`nERROR: $_" -ForegroundColor Red
    exit 1
}
