# sysadmin-automation-scripts

A curated collection of lightweight, dependency-free **PowerShell** and **Bash** scripts designed for day-to-day Linux and Windows Server administration, health checks, and automated maintenance.

## Contents

| Script | Platform | Description |
| :--- | :--- | :--- |
| `linux-health-check.sh` | Linux (Ubuntu/Debian) | Checks CPU load, RAM usage, disk space thresholds, and critical systemd services. |
| `win-service-watchdog.ps1` | Windows Server / 10 / 11 | Monitors critical Windows services and automatically restarts stopped ones with logging. |

## Quick Usage

### Linux (`linux-health-check.sh`)
```bash
chmod +x linux-health-check.sh
./linux-health-check.sh
