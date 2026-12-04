# Contributing to SONIWIYU OS

Thank you for helping with SONIWIYU OS.

## Supported device scope

Only these devices are currently in scope:

- `land`: Xiaomi Redmi 3S / Redmi 3X (MSM8937).
- `rolex`: Xiaomi Redmi 4A (MSM8917).

Do not add unrelated Xiaomi codenames or copy another device's BoardConfig without verifying hardware and partition differences.

## Device contribution checklist

Every device submission must include:

- Device tree with `AndroidProducts.mk`, product makefile, `device.mk`, and complete `BoardConfig.mk`.
- Correct init scripts, fstab, ueventd rules, overlays and sepolicy.
- Documented kernel source, branch/commit, defconfig and build integration.
- Vendor extraction instructions and a list of required proprietary files.
- Firmware requirements and source firmware build identifiers.
- Partition map, boot image header, page size, cmdline and DTB/DTBO handling.
- Build instructions and exact lunch target.
- Build log and generated artifact list.
- Hardware test report from the actual device.

Do not commit proprietary files unless their license explicitly permits redistribution.

## Reproducible builds

- Record the AOSP manifest revision.
- Pin external project revisions in the Repo manifest when practical.
- Record kernel commit and toolchain.
- Keep `land` and `rolex` configuration separate.
- Do not silently change Android platform versions.
- Do not mark a device as supported before on-device testing.

## Pull requests

Explain the device, source revision, changes, test commands, build result and known issues. Include logs with personal data, serial numbers and private paths removed.
