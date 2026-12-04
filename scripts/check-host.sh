#!/usr/bin/env bash
set -euo pipefail

echo "===== SONIWIYU OS HOST CHECK ====="

if [[ ! -r /etc/os-release ]]; then
    echo "ERROR: cannot identify Linux distribution." >&2
    exit 1
fi

. /etc/os-release
printf 'OS: %s\n' "${PRETTY_NAME:-unknown}"

if [[ "${ID:-}" != "ubuntu" ]]; then
    echo "WARNING: Ubuntu is the documented build host; this system is not Ubuntu."
fi

echo
echo "===== CPU ====="
command -v nproc >/dev/null && printf 'Logical CPUs: %s\n' "$(nproc)" || true
command -v lscpu >/dev/null && lscpu | grep -E 'Architecture|Model name|CPU\(s\)' | head -n 5 || true

echo
echo "===== MEMORY ====="
if command -v free >/dev/null; then
    free -h
else
    echo "free command unavailable"
fi

echo
echo "===== ROOT FILESYSTEM ====="
df -hT /

echo
echo "===== REQUIRED TOOLS ====="
missing=0
for cmd in git curl python3 make gcc; do
    if command -v "$cmd" >/dev/null 2>&1; then
        printf 'OK   %s: %s\n' "$cmd" "$(command -v "$cmd")"
    else
        printf 'MISS %s\n' "$cmd"
        missing=1
    fi
done

for cmd in repo java; do
    if command -v "$cmd" >/dev/null 2>&1; then
        printf 'OK   %s: %s\n' "$cmd" "$(command -v "$cmd")"
    else
        printf 'MISS %s (install/configure before AOSP sync/build)\n' "$cmd"
        missing=1
    fi
done

echo
echo "===== RESULT ====="
if [[ "$missing" -eq 0 ]]; then
    echo "Basic tools found. This does not certify that the host meets every AOSP requirement."
else
    echo "Some tools are missing. Install the documented AOSP dependencies before proceeding."
fi

echo "Check current requirements: https://source.android.com/docs/setup/start/requirements"
