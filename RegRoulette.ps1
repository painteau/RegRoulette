<#
.SYNOPSIS
    RegRoulette - A PowerShell script that randomly deletes 10 registry keys.

.DESCRIPTION
    WARNING: This script is potentially dangerous and can cause system instability or failure.
    It randomly selects and deletes registry keys. Use at your own risk and only in controlled
    environments such as test systems or virtual machines.

.NOTES
    Author: AI Assistant
    Date: Created on request
    Version: 1.0
    Warning: FOR EDUCATIONAL PURPOSES ONLY. DO NOT RUN ON PRODUCTION SYSTEMS.
#>

# Require administrator privileges
#Requires -RunAsAdministrator

# Script configuration
$NumKeysToDelete = 10
$SafetyMode = $true  # Safety mode enabled - DESTRUCTIVE MODE DISABLED!

# Define registry paths to target - INCLUDES CRITICAL SYSTEM PATHS!
# These paths can cause significant system damage when modified
$SaferRegistryPaths = @(
    # User profile paths
    "HKCU:\Software\Microsoft\Windows\CurrentVersion",
    "HKCU:\Software\Microsoft\Windows NT",
    "HKCU:\Software\Classes",
    "HKCU:\System",
    
    # System paths - EXTREMELY DANGEROUS
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion",
    "HKLM:\SOFTWARE\Microsoft\Windows NT",
    "HKLM:\SYSTEM\CurrentControlSet\Services",
    "HKLM:\SYSTEM\CurrentControlSet\Control"
)

# Previously critical paths now included for maximum destruction
# These paths are now available for targeting

function Backup-RegistryKey {
    param (
        [Parameter(Mandatory=$true)]
        [string]$KeyPath
    )

    try {
        # Create backup directory if it doesn't exist
        $backupDir = Join-Path $PSScriptRoot "RegistryBackups"
        if (-not (Test-Path $backupDir)) {
            New-Item -Path $backupDir -ItemType Directory -Force | Out-Null
        }

        # Generate backup filename with timestamp
        $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
        $safeName = ($KeyPath -replace '[:\\\\]', '_')
        $backupFile = Join-Path $backupDir "Backup_${timestamp}_${safeName}.reg"

        # Export the registry key
        $regPath = $KeyPath -replace 'HKCU:', 'HKEY_CURRENT_USER' -replace 'HKLM:', 'HKEY_LOCAL_MACHINE'
        $result = reg export "$regPath" "$backupFile" /y 2>&1

        if ($LASTEXITCODE -eq 0) {
            Write-Host "[BACKUP] Registry key backed up to: $backupFile" -ForegroundColor Green
            return $backupFile
        } else {
            Write-Warning "Failed to backup registry key: $KeyPath"
            return $null
        }
    } catch {
        Write-Warning "Error creating backup for $KeyPath: $_"
        return $null
    }
}

function Get-RandomRegistryKeys {
    param (
        [int]$Count = 10
    )
    
    $selectedKeys = @()
    $allKeys = @()
    
    # Get all subkeys from safer paths
    foreach ($path in $SaferRegistryPaths) {
        if (Test-Path $path) {
            try {
                # Get keys recursively but limit depth to avoid too many keys
                $keys = Get-ChildItem -Path $path -Recurse -Depth 2 -ErrorAction SilentlyContinue | 
                        Where-Object { $_.PSIsContainer } | 
                        Select-Object -ExpandProperty PSPath
                $allKeys += $keys
            } catch {
                Write-Warning "Error accessing path $path: $_"
            }
        }
    }
    
    # If we don't have enough keys, reduce the count
    $actualCount = [Math]::Min($Count, $allKeys.Count)
    
    if ($actualCount -eq 0) {
        Write-Warning "No registry keys found in the specified paths."
        return @()
    }
    
    # Select random keys
    $randomIndices = Get-Random -Count $actualCount -InputObject (0..($allKeys.Count-1))
    foreach ($index in $randomIndices) {
        $selectedKeys += $allKeys[$index]
    }
    
    return $selectedKeys
}

function Remove-RegistryKey {
    param (
        [Parameter(Mandatory=$true)]
        [string]$KeyPath,
        [bool]$SimulateOnly = $false
    )

    try {
        # Check if the key exists
        if (-not (Test-Path -Path $KeyPath)) {
            Write-Warning "Registry key does not exist: $KeyPath"
            return $false
        }

        if ($SimulateOnly) {
            # SIMULATION MODE - No actual deletion
            Write-Host "[SIMULATION] Would delete registry key: $KeyPath" -ForegroundColor Yellow
            return $true
        } else {
            # REAL MODE - Actually delete the key
            # Backup before deletion
            Backup-RegistryKey -KeyPath $KeyPath

            Remove-Item -Path $KeyPath -Recurse -Force -ErrorAction Stop
            Write-Host "[DELETED] Registry key removed: $KeyPath" -ForegroundColor Red
            return $true
        }
    } catch {
        Write-Error "Failed to delete registry key $KeyPath: $_"
        return $false
    }
}

# Main script execution
Write-Host "===== Registry Roulette ====="
Write-Host "WARNING: This script will randomly select registry keys!" -ForegroundColor Red
Write-Host "This can cause system instability or failure if run in REAL mode." -ForegroundColor Red
Write-Host ""
Write-Host "Current mode: $($SafetyMode ? 'SIMULATION (no actual deletions)' : 'DANGEROUS (will delete keys!)')" -ForegroundColor ($SafetyMode ? 'Green' : 'Red')
Write-Host "Number of keys to target: $NumKeysToDelete"
Write-Host ""

# Confirmation prompts for safety
if (-not $SafetyMode) {
    Write-Host "=== DANGER: DESTRUCTIVE MODE ===" -ForegroundColor Red
    Write-Host "You are about to run this script in REAL mode." -ForegroundColor Red
    Write-Host "This will ACTUALLY DELETE registry keys!" -ForegroundColor Red
    Write-Host ""

    $confirmation1 = Read-Host "Are you ABSOLUTELY SURE you want to continue? (Type 'YES' to confirm)"
    if ($confirmation1 -ne "YES") {
        Write-Host "Operation cancelled by user." -ForegroundColor Yellow
        exit
    }

    $confirmation2 = Read-Host "This is your FINAL WARNING. Type 'DELETE' to proceed"
    if ($confirmation2 -ne "DELETE") {
        Write-Host "Operation cancelled by user." -ForegroundColor Yellow
        exit
    }

    Write-Host ""
    Write-Host "PROCEEDING WITH DESTRUCTIVE OPERATIONS..." -ForegroundColor Red
} else {
    Write-Host "=== SIMULATION MODE ===" -ForegroundColor Green
    Write-Host "This script will SIMULATE deletion without making actual changes." -ForegroundColor Green
    Write-Host ""

    $confirmation = Read-Host "Press ENTER to continue with simulation, or type 'CANCEL' to exit"
    if ($confirmation -eq "CANCEL") {
        Write-Host "Operation cancelled by user." -ForegroundColor Yellow
        exit
    }
}

# Get random registry keys
$keysToDelete = Get-RandomRegistryKeys -Count $NumKeysToDelete

# Show selected keys
Write-Host ""
Write-Host "Selected keys for processing:" -ForegroundColor Cyan
$keysToDelete | ForEach-Object { Write-Host " - $_" }
Write-Host ""

# Process the keys
$processedCount = 0
foreach ($key in $keysToDelete) {
    $result = Remove-RegistryKey -KeyPath $key -SimulateOnly $SafetyMode
    if ($result) { $processedCount++ }
}

# Summary
Write-Host ""
Write-Host "===== Operation Complete =====" -ForegroundColor Cyan
Write-Host "Keys processed: $($keysToDelete.Count)"

if ($SafetyMode) {
    Write-Host "Keys simulated: $processedCount" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "SIMULATION MODE: No actual changes were made to the registry." -ForegroundColor Green
    Write-Host "Your system is safe." -ForegroundColor Green
} else {
    Write-Host "Keys deleted: $processedCount" -ForegroundColor Red
    Write-Host ""
    Write-Host "DESTRUCTIVE MODE: $processedCount registry keys were permanently deleted!" -ForegroundColor Red
    Write-Host "System stability may be compromised." -ForegroundColor Red
    Write-Host "Backups have been saved to: $(Join-Path $PSScriptRoot 'RegistryBackups')" -ForegroundColor Yellow
}