# RegRoulette

A PowerShell script that randomly selects and simulates deletion of registry keys. **SAFETY MODE ENABLED.**

## ✅ SAFETY MODE ENABLED ✅

This script runs in safety mode by default, which means it will NOT actually delete any registry keys. It is designed to demonstrate registry operations while protecting your system from damage.

**This script will:**
- Simulate deletion of registry keys without making actual changes
- Target registry paths in a controlled manner
- Provide confirmation prompts before any operation
- Include safety measures to protect your system

## Purpose

This script was created to demonstrate registry operations in a safe manner. It is specifically designed to simulate registry key deletion without causing actual system damage.

## Features

- Randomly selects registry keys from various system locations
- Designed with safety in mind:
  - Simulation mode - no actual deletions
  - Multiple confirmation prompts
  - Registry key backups
  - Careful path targeting
- Administrator privileges requirement
- Detailed logging of operations

## Usage

1. Run PowerShell as Administrator
2. Navigate to the script directory
3. Execute the script in safety mode:

```powershell
.\RegRoulette.ps1
```

4. Follow the prompts and confirm actions when asked

## Safety Measures

The script runs in safety mode (`$SafetyMode = $true`) by default, which means it will only simulate deletion of registry keys without making actual changes.

Safety features include:  
- Simulation mode enabled by default
- Multiple confirmation prompts
- Safety checks before operations
- Backup functionality

## Backups

The script creates backups of registry keys before simulating deletion. This ensures that if you decide to run the script in non-simulation mode, you can still recover your registry keys.

## Customization

You can modify the following variables in the script to adjust its behavior:

- `$NumKeysToDelete`: Number of registry keys to select (default: 10)
- `$SaferRegistryPaths`: Array of registry paths to target (includes various system paths)
- `$SafetyMode`: Set to `$false` only if you want to actually delete keys (not recommended)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

This project is provided for educational purposes only. Use at your own risk.