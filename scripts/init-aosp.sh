#!/usr/bin/env bash
set -euo pipefail

AOSP_URL="https://android.googlesource.com/platform/manifest"
AOSP_BRANCH="${AOSP_BRANCH:-}"
DEST="${1:-}"

if [[ -z "$DEST" || -z "$AOSP_BRANCH" ]]; then
    echo "Usage:"
    echo "  AOSP_BRANCH=<verified-android18-branch> $0 <checkout-directory>"
    exit 2
fi

if [[ ! "$AOSP_BRANCH" =~ ^android18([.-]|$) ]]; then
    echo "ERROR: refusing branch '$AOSP_BRANCH'."
    echo "This project targets Android 18; Android 17 branches are not accepted."
    exit 3
fi

if ! command -v repo >/dev/null 2>&1; then
    echo "ERROR: 'repo' command is not installed or not in PATH." >&2
    exit 4
fi

if ! command -v git >/dev/null 2>&1; then
    echo "ERROR: git is not installed." >&2
    exit 4
fi

echo "Checking that $AOSP_BRANCH exists in the official AOSP manifest..."
if ! git ls-remote --exit-code --heads "$AOSP_URL" "refs/heads/$AOSP_BRANCH" >/dev/null 2>&1; then
    echo "ERROR: branch '$AOSP_BRANCH' was not found on the official AOSP manifest."
    echo "Do not substitute Android 17. Recheck https://source.android.com/docs/whatsnew/site-updates"
    exit 5
fi

if [[ -e "$DEST" && -n "$(find "$DEST" -mindepth 1 -maxdepth 1 -print -quit 2>/dev/null)" ]]; then
    echo "ERROR: destination exists and is not empty: $DEST" >&2
    exit 6
fi

mkdir -p "$DEST"
cd "$DEST"

repo init --partial-clone --no-use-superproject -u "$AOSP_URL" -b "$AOSP_BRANCH"

echo
echo "AOSP manifest initialized at: $DEST"
echo "NEXT: add the verified SONIWIYU local manifest under .repo/local_manifests/."
echo "Do not run repo sync until all project URLs, paths and revisions are real and reviewed."
