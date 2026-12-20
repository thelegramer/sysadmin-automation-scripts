<#
.SYNOPSIS
    Monitors critical Windows services and automatically restarts stopped ones with logging.
.EXAMPLE
    .\win-service-watchdog.ps1 -Services "Spooler","W32Time" -LogPath "C:\Logs\watchdog.log"
#>
param (
    [Parameter(Mandatory = $true)]
    [string[]]$Services,

    [string]$LogPath = "C:\Logs\service-watchdog.log"
)

# Ensure log directory exists
$logDir = Split-Path -Path $LogPath -Parent
if (-not (Test-Path -Path $logDir)) {
    New-Item -ItemType Directory -Path $logDir -Force | Out-Null
}

function Write-Log {
    param ([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "$timestamp - $Message" | Out-File -FilePath $LogPath -Append -Encoding utf8
}

foreach ($svcName in $Services) {
    try {
        $service = Get-Service -Name $svcName -ErrorAction Stop
        if ($service.Status -ne 'Running') {
            Write-Log "[ALERT] Service '$svcName' is $($service.Status). Attempting restart..."
            Start-Service -Name $svcName -ErrorAction Stop
            Start-Sleep -Seconds 2
            $updated = Get-Service -Name $svcName
            Write-Log "[OK] Service '$svcName' status is now: $($updated.Status)."
        } else {
            Write-Log "[OK] Service '$svcName' is running normally."
        }
    } catch {
        Write-Log "[ERROR] Failed to check/restart '$svcName': $($_.Exception.Message)"
    }
}
