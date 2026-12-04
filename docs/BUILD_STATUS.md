# SONIWIYU OS build status

Last checked: 2026-12-05

## Platform

- Requested target: Android 18.
- Public AOSP branch verified for Android 18: **No**.
- AOSP's public `android-latest-release` currently resolves to `android17-qpr2-release`.
- Do not label an Android 17 checkout as Android 18.
- Recheck Google's official release page before initializing the platform source.

Official references:
- https://source.android.com/docs/whatsnew/site-updates
- https://source.android.com/docs/setup/download
- https://android.googlesource.com/platform/manifest

## Device status

| Requirement | land | rolex |
|---|---|---|
| Product makefiles | Not validated | Not validated |
| Complete BoardConfig | Missing / not validated | Missing / not validated |
| Device init and fstab | Not validated | Not validated |
| Kernel integration | Not validated | Not validated |
| Vendor blobs | Not included / not validated | Not included / not validated |
| SELinux policy | Not validated | Not validated |
| Boot image layout | Must be audited | Must be audited |
| Successful build | Not achieved | Not achieved |
| Successful hardware boot | Not achieved | Not achieved |

## Release gates

A device may be marked buildable only when:
1. The selected AOSP branch is verified and pinned.
2. The local Repo manifest references real, accessible repositories and immutable revisions or maintained branches.
3. Product makefiles and BoardConfig pass validation.
4. Required vendor files and firmware are supplied lawfully.
5. The kernel, DTB/DTBO, ramdisk, boot header and partition layout match the device.
6. The target-files/OTA package builds successfully.
7. A maintainer tests installation, first boot, reboot and core hardware functions on the actual device.

Never describe a compile-only result as a bootable ROM.
