# Xiaomi device-tree collection

Both supported devices live inside this SONIWIYU-OS repository. There is no separate device-tree repository.

- `land/`: Redmi 3S / 3X, Qualcomm MSM8937.
- `rolex/`: Redmi 4A, Qualcomm MSM8917.
- `common/`: only source and configuration proven to be shared by both devices.

Each device keeps its own product definition, BoardConfig, kernel/DTB selection, partition and boot-image settings, display/touch configuration, init/fstab, firmware dependencies and hardware policy. Do not force common files merely to reduce duplication.

The shared directory is intentionally conservative. A file belongs in `common/` only after checking that its values and behavior are valid on both MSM8937 and MSM8917 devices.

This is a bring-up layout, not a declaration that either device is currently buildable or bootable. Product makefiles, vendor dependencies, manifest entries and hardware validation remain required.
