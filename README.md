# SONIWIYU OS

SONIWIYU OS is an AOSP-based custom ROM project planned for two Xiaomi devices:

| Codename | Device | SoC |
|---|---|---|
| `land` | Redmi 3S / Redmi 3X | Qualcomm MSM8937 |
| `rolex` | Redmi 4A | Qualcomm MSM8917 |

## Project direction

- Target platform: Android 18 (AOSP).
- UI and branding: original SONIWIYU design.
- Build host: 64-bit Ubuntu Linux PC.
- Device support: separate product/device configurations for `land` and `rolex`.
- Kernel: `soniwiyu/SONIWIYU-Kernel` is a candidate integration; compatibility with the target Android release must be demonstrated before it is selected.
- Scope is limited to `land` and `rolex`.

## Important build status

**This repository is a build-system foundation, not a bootable ROM yet.**

As of 2026-12-05, the public AOSP release manifest still points to Android 17 (the current public release branch is `android17-qpr2-release`). An Android 18 public AOSP branch has not been verified. The initialization script therefore refuses to initialize an Android 17 branch as Android 18.

Device trees, complete BoardConfig files, proprietary vendor blobs, firmware dependencies, SELinux policy, boot-image packaging, and tested product lunch targets must be completed for each device before a device build can succeed.

Check the official AOSP release status:
- https://source.android.com/docs/whatsnew/site-updates
- https://source.android.com/docs/setup/download

## Repository layout

```
docs/                  Project status and contributor documentation
manifest/              Repo manifest integration notes/templates
scripts/                Host checks, AOSP initialization, validation, build
device/xiaomi/land/     land bring-up requirements
device/xiaomi/rolex/    rolex bring-up requirements
vendor/                 Proprietary blob and vendor policy notes
kernel/                 Kernel integration notes
```

## Quick start

Clone this repository:

```bash
git clone https://github.com/soniwiyu/SONIWIYU-OS.git
cd SONIWIYU-OS
git checkout android18-build-foundation
```

Check the build host:

```bash
bash scripts/check-host.sh
```

When Google publishes a verifiable Android 18 AOSP branch, initialize a separate AOSP checkout:

```bash
export AOSP_BRANCH='<verified-android18-branch>'
bash scripts/init-aosp.sh "$HOME/SONIWIYU/aosp18"
```

Do not replace the branch with `android-latest-release` until that manifest actually resolves to Android 18.

## Device build

A device can be built only after its device tree, product makefiles, BoardConfig, vendor configuration, kernel integration, and local Repo manifest entries have been added and validated.

Validate prerequisites:

```bash
bash scripts/validate-device.sh land "$HOME/SONIWIYU/aosp18"
bash scripts/validate-device.sh rolex "$HOME/SONIWIYU/aosp18"
```

Build one device at a time:

```bash
bash scripts/build-device.sh land "$HOME/SONIWIYU/aosp18"
bash scripts/build-device.sh rolex "$HOME/SONIWIYU/aosp18"
```

These commands intentionally stop if required device source is missing. They do not create fake device configurations or claim that a ROM is bootable.

## Proprietary files

This project does not publish Xiaomi/Qualcomm proprietary firmware or vendor libraries unless redistribution rights are confirmed. Contributors should follow each component's license and use the device-specific extraction process documented by the device maintainers.

## Contribution policy

Only `land` and `rolex` are in scope. A device is not marked supported until the exact source revision builds, produces installable images, and passes on-device boot and hardware testing. See [CONTRIBUTING.md](docs/CONTRIBUTING.md).
