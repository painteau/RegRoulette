# RegRoulette

A PowerShell script that randomly selects and deletes registry keys. **DESTRUCTIVE BY DESIGN.**

## 💀 DESTRUCTIVE MODE ENABLED 💀

This script is **INTENTIONALLY DESTRUCTIVE** and WILL cause system instability or failure. It is designed to aggressively target and delete critical registry keys without confirmation or backups.

**This script will:**
- Cause immediate and irreversible damage to your Windows installation
- Target critical system registry paths
- Execute without safety confirmations
- Provide no recovery options

## Purpose

This script was created to demonstrate the destructive potential of registry manipulation. It is specifically designed to cause system damage by targeting critical registry paths.

## Features

- Randomly selects registry keys from critical system locations
- Designed for maximum destruction:
  - No simulation mode - deletes immediately
  - No confirmation prompts
  - No registry key backups
  - Targets critical system paths
- Administrator privileges requirement
- Detailed logging of destruction

## Usage

1. Run PowerShell as Administrator
2. Navigate to the script directory
3. Execute the script to begin immediate destruction:

```powershell
.\RegRoulette.ps1
```

4. No prompts - destruction begins immediately

## No Safety Measures

The script runs in destructive mode (`$SafetyMode = $false`) by default, which means it will immediately delete registry keys without confirmation.

All safety features have been intentionally removed:  
- No simulation mode
- No confirmation prompts
- No safety checks
- No recovery options

## No Backups

The script does not create any backups before deletion. All changes are permanent and irreversible.

## Customization

You can modify the following variables in the script to increase destruction:

- `$NumKeysToDelete`: Number of registry keys to delete (default: 10, increase for more damage)
- `$SaferRegistryPaths`: Array of registry paths targeted for deletion (already includes critical system paths)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

This project is provided for educational purposes only. Use at your own risk.