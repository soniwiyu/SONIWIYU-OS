#!/usr/bin/env bash
set -euo pipefail

DEVICE="${1:-}"
AOSP_TOP="${2:-}"

case "$DEVICE" in
    land|rolex) ;;
    *)
        echo "Usage: $0 <land|rolex> <aosp-checkout>" >&2
        exit 2
        ;;
esac

if [[ -z "$AOSP_TOP" || ! -d "$AOSP_TOP" ]]; then
    echo "ERROR: AOSP checkout directory does not exist: $AOSP_TOP" >&2
    exit 2
fi

DEVICE_DIR="$AOSP_TOP/device/xiaomi/$DEVICE"
VENDOR_DIR="$AOSP_TOP/vendor/xiaomi/$DEVICE"

failed=0
check_file() {
    local path="$1"
    if [[ -s "$path" ]]; then
        printf 'OK   %s\n' "$path"
    else
        printf 'MISS %s\n' "$path"
        failed=1
    fi
}

echo "===== VALIDATE DEVICE: $DEVICE ====="
check_file "$DEVICE_DIR/AndroidProducts.mk"
check_file "$DEVICE_DIR/BoardConfig.mk"
check_file "$DEVICE_DIR/device.mk"

if [[ -d "$VENDOR_DIR" ]]; then
    echo "OK   vendor directory exists: $VENDOR_DIR"
else
    echo "MISS vendor directory: $VENDOR_DIR"
    failed=1
fi

if [[ -f "$DEVICE_DIR/AndroidProducts.mk" ]]; then
    if ! grep -qi "soniwiyu_$DEVICE" "$DEVICE_DIR/AndroidProducts.mk"; then
        echo "WARN AndroidProducts.mk does not visibly reference soniwiyu_$DEVICE"
    fi
fi

if [[ "$failed" -ne 0 ]]; then
    echo
    echo "NOT READY: required device source is missing."
    echo "This checker does not validate hardware correctness, sepolicy, kernel ABI or bootability."
    exit 1
fi

echo
echo "Basic files exist. A maintainer must still review the device configuration and test a real build."
