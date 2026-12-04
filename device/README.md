# Device source

Device-specific source is expected under:

- `device/xiaomi/land`
- `device/xiaomi/rolex`

Each device must have its own product makefiles, BoardConfig, init configuration, fstab, overlays and SELinux policy.

The devices share a project but not assumptions about:
- SoC and board configuration.
- Display panel and touch controller.
- Partition sizes and boot image format.
- DTB/DTBO selection.
- Wi-Fi, Bluetooth, camera and audio implementation.
- Firmware and proprietary libraries.

Do not copy one device's complete BoardConfig or init files into the other device tree without hardware verification.
