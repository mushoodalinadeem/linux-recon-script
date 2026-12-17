# Linux Recon Script

A Bash script that automates basic Linux system reconnaissance — the first step
of almost every internal security engagement.

## What it does

The script collects the following information and writes it into a single report:

- Hostname
- Operating System version
- Kernel version
- Currently logged-in users
- Listening network ports
- Top running processes
- Disk usage

## Usage

```bash
chmod +x recon.sh
./recon.sh
```

The report is saved to `/tmp/recon_report.txt`.

## Requirements

- A Linux system with standard coreutils (`ss`, `df`, `who`, `ps`)
- Write access to `/tmp` (the script checks this and exits with status 1 if missing)

## Why this exists

Every red team / pentest engagement starts with recon. This script automates
the first five minutes of that process, and demonstrates functional, modular
Bash scripting (one function per check).

## Disclaimer

For use only on systems you own or have explicit written authorisation to test.
