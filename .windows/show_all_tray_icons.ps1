# Keeps every system tray icon visible on the Windows 11 taskbar.
# Usage:
#   show_all_tray_icons.ps1            Show all current icons once.
#   show_all_tray_icons.ps1 -Schedule  Also repeat it in the background every few minutes,
#                                      because Windows hides the icons of new apps by default.
# To stop it: Unregister-ScheduledTask -TaskName 'Show all tray icons'

param([switch]$Schedule)

$ErrorActionPreference = 'Stop'

$taskName = 'Show all tray icons'
$intervalMinutes = 5
$iconSettings = 'HKCU:\Control Panel\NotifyIconSettings'

# Each subkey is one icon. IsPromoted = 1 is the "On" switch in
# Settings > Personalization > Taskbar > Other system tray icons.
$changed = 0
if (Test-Path -LiteralPath $iconSettings) {
    foreach ($icon in Get-ChildItem -LiteralPath $iconSettings) {
        if ($icon.GetValue('IsPromoted') -ne 1) {
            Set-ItemProperty -LiteralPath $icon.PSPath -Name IsPromoted -Value 1 -Type DWord
            $changed++
        }
    }
}
Write-Host "Tray icons changed to visible: $changed"

if ($Schedule) {
    # conhost --headless prevents a console window from flashing on every run.
    $action = New-ScheduledTaskAction -Execute "$env:SystemRoot\System32\conhost.exe" -Argument (
        '--headless powershell.exe -NoProfile -ExecutionPolicy Bypass -File "{0}"' -f $PSCommandPath)
    $trigger = New-ScheduledTaskTrigger -Once -At (Get-Date) `
        -RepetitionInterval (New-TimeSpan -Minutes $intervalMinutes)
    $settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -AllowStartIfOnBatteries `
        -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Minutes 1)
    Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Settings $settings `
        -Description 'Keeps every system tray icon visible.' -Force | Out-Null
    Write-Host "Scheduled task '$taskName' runs every $intervalMinutes minutes."
}
