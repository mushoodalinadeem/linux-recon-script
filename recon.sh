#!/bin/bash
REPORT="${1:-/tmp/recon_report.txt}"

for cmd in hostname uname who ss ps awk grep head dirname; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
       echo "Error: required command not found: $cmd" >&2
       exit 1
    fi
done

if [ ! -w "$(dirname "$REPORT")" ]; then
    echo "Error: directory $(dirname "$REPORT") is not writeable" >&2
    exit 1
fi

print_header() {
    echo "=============================="
    echo "       SYSTEM REPORT          "
    echo "=============================="
    echo "Generated: $(date)"
    echo
}

print_system_info() {
    local os_name
    os_name=$(grep '^PRETTY_NAME' /etc/os-release | cut -d '"' -f2)
    echo "[1] SYSTEM INFORMATION"
    echo "Hostname: $(hostname)"
    echo "OS: $os_name"
    echo "Kernel: $(uname -r)"
    echo
}

print_users() {
    local users
    users=$(who)
    echo "[2] USERS (who)"
    if [ -n "$users" ]; then
        echo "$users"
    else
       echo "(no interactive login session found)"
    fi
    echo
}

print_services() {
    echo "[3] SERVICES "
    ss -tlnp
    echo
}

print_processes() {
    echo "[4] PROCESSES "
    ps aux --sort=-%cpu | head -n 11
    echo
}

print_disk_usage() {
    echo "[5] DISK USAGE "
    df -h 
    echo
}

print_footer() {
    echo "============================================"
    echo "       REPORT GENERATED SUCCESSFULLY"
    echo "============================================"
}

main() {
    print_header
    print_system_info
    print_users
    print_services
    print_processes
    print_disk_usage
    print_footer
}


main > "$REPORT"
