# Sentinel Integrity Monitor

Sentinel is a lightweight Linux integrity monitoring tool designed to detect changes
to critical system files and directories.

It generates a baseline hash set and compares the current system state against that 
baseline, logging any changes for review.

## Features
- Baseline file integrity tracking
- Recursive hashing of system paths
- Detailed log output
- Designed for cron-based execution

## Projects Structure
- scripts/           Main execution scripts
- integrity/         Integrity logic
- logs/              Runtime logs (not committed)
- BASELINE           Stored baseline reference

## Usage
Run manually:
    sudo ./scripts/check_integrity.sh

Logs will be written to the logs/ directory.

## Notes
- Requires sudo privileges to read protected system paths
- Intended for learning, monitoring, and defensive security practice
