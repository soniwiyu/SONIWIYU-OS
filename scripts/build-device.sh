#!/usr/bin/env bash
set -euo pipefail

DEVICE="${1:-}"
AOSP_TOP="${2:-}"
JOBS="${JOBS:-$(nproc)}"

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

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "$SCRIPT_DIR/validate-device.sh" "$DEVICE" "$AOSP_TOP"

cd "$AOSP_TOP"

if [[ ! -f build/envsetup.sh ]]; then
    echo "ERROR: this directory is not an AOSP checkout." >&2
    exit 3
fi

echo "Target: soniwiyu_${DEVICE}-userdebug"
echo "Jobs:   $JOBS"
echo "NOTE: lunch target must be declared by the device product makefiles."

# shellcheck disable=SC1091
source build/envsetup.sh
lunch "soniwiyu_${DEVICE}-userdebug"

echo "Starting build for $DEVICE..."
m -j"$JOBS"

echo
echo "Build command completed. Inspect out/target/product/$DEVICE."
echo "A successful compile does not prove that the image boots on hardware."
