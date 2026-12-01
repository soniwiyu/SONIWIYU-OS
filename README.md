# SONIWIYU OS

SONIWIYU OS is an AOSP Android 17 ROM project for exactly two Xiaomi devices:

| Codename | Device | Platform |
|---|---|---|
| `land` | Redmi 3S / Redmi 3X | Qualcomm MSM8937 |
| `rolex` | Redmi 4A | Qualcomm MSM8917 |

## Project decisions

- Base: AOSP Android 17 (`android17-release`)
- Kernel source: [soniwiyu/SONIWIYU-Kernel](https://github.com/soniwiyu/SONIWIYU-Kernel), Linux 7.3.5
- Root solution: KernelSU integrated into the device kernel
- One shared AOSP source checkout for both device builds
- Separate device configuration, proprietary vendor files, and firmware handling for `land` and `rolex`
- Only `land` and `rolex` are in scope

## Repository status

Initial project documentation is in place. The exact kernel checkout path and local Repo manifest are pending verification against the kernel repository layout. Device trees, vendor blobs, firmware, kernel build integration, lunch targets, and installer logic have not yet been added or validated.

## Initialize AOSP

Use a supported 64-bit Linux build host with the storage, RAM, and toolchain requirements documented by AOSP. Android ROM compilation is not performed directly on the Android/Termux phone.

```bash
mkdir -p ~/SONIWIYU-OS
cd ~/SONIWIYU-OS
repo init --partial-clone --no-use-superproject -b android-latest-release -u https://android.googlesource.com/platform/manifest
```

The AOSP `android-latest-release` manifest currently resolves to the Android 17 release branch. Do not run `repo sync` until the project local manifest has been added and its kernel project path verified.

## Build status

No device is considered bootable until its device tree, vendor files, firmware dependencies, kernel image/DTB packaging, SELinux policy, and boot/recovery image layout have been validated on hardware.
