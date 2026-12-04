# Xiaomi Redmi 3S / 3X (land)

SoC family: Qualcomm MSM8937.

This directory is a bring-up specification. It is not yet a complete device tree and does not define a valid lunch target.

Required before enabling builds:
- Verified product makefiles and complete BoardConfig.
- Stock boot/recovery image analysis and partition map.
- Correct DTB/DTBO selection and boot header parameters.
- Display panel and touchscreen configuration.
- MSM8937 GPU, audio, camera, radio and connectivity support.
- Vendor blob extraction list and firmware dependencies.
- Init, fstab, ueventd and SELinux policy.
- Kernel source revision, defconfig and packaging method.
- Build and physical-device test logs.

Known baseline: stock firmware archive and stock boot image were previously extracted for analysis. Re-verify exact files and checksums in the maintainer's workspace before using them.
