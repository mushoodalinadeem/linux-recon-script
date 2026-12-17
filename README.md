# Linux Recon Script

## Overview

A Bash learning project that writes a plain-text snapshot of a local Linux system. The report is intended for private review on your own machine.

## Features

- System information, including the hostname, operating system and kernel version
- Login sessions and local service information
- A CPU usage snapshot of up to ten processes and a disk usage summary

## Requirements

The script uses Bash and reads Linux system information from `/etc/os-release`. On Arch Linux and EndeavourOS, the commands come from these packages.

| Package | Commands |
| --- | --- |
| bash | bash |
| coreutils | cut, date, df, dirname, head, uname, who |
| inetutils | hostname |
| iproute2 | ss |
| procps-ng | ps |
| grep | grep |
| gawk or another awk provider | awk |

The script checks for `awk` at startup even though the report functions currently do not use it.

## Installation

Clone the repository into a new directory with Git.

```sh
git clone https://github.com/mushoodalinadeem/linux-recon-script.git
cd linux-recon-script
bash -n recon.sh
```

The syntax check succeeds silently. It does not generate a report or test runtime dependencies. No background service is required.

## Usage

Use a normal user account on a machine you own or have permission to administer. The script accepts an optional output file path. The default is `/tmp/recon_report.txt`. An existing file at the chosen path can be overwritten.

For a private local report, use a fresh directory outside the repository and restrict permissions to your account.

```sh
(
  umask 077
  report_dir=$(mktemp -d "$HOME/linux-report.XXXXXXXX") || exit 1
  bash recon.sh "$report_dir/recon_report.txt" &&
    printf 'Report path = %s\n' "$report_dir/recon_report.txt"
)
```

This example also requires `mktemp` from coreutils. The subshell keeps the permission change local to this example.

## Example output

Fictional excerpt with identifying details omitted.

```text
[1] SYSTEM INFORMATION
Hostname: example-host
OS: Example Linux
Kernel: example-version

[2] USERS (who)
(no interactive login session found)
```

## Error handling

A missing command in the startup checklist or a failed directory write check produces an error on standard error and exit status 1. Check the named dependency or choose an existing directory you own. The shell can still fail to open the output file even when its parent directory is writable.

## Security and privacy

Reports may contain usernames, command arguments and other private data. Keep them off GitHub and redact any excerpts before sharing. Avoid predictable filenames in shared directories. The ignore rules cover the default filename and selected folders. A custom filename may still be tracked. Review staged changes with `git diff --cached` before committing.

## Limitations

- The startup checklist omits `date`, `cut` and `df`. A success footer does not guarantee every section completed.
- Login records can be empty, and some process details may be unavailable to a normal user.
- The report is a point-in-time snapshot. It does not provide continuous monitoring.

## Author

[Mushood Ali Nadeem](https://github.com/mushoodalinadeem) · Little Journey, Week 1
