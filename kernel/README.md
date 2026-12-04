# Kernel integration

Candidate source: https://github.com/soniwiyu/SONIWIYU-Kernel

The kernel source must not be assumed compatible merely because it compiles.

Before integration, record and validate:
- Exact kernel commit and branch.
- Separate land and rolex defconfig files.
- Architecture, cross-compiler and LLVM version.
- Required kernel configuration for Android Binder, SELinux, filesystems and device drivers.
- DTB/DTBO build and packaging.
- Boot image header, page size, cmdline and ramdisk expectations.
- Vendor module compatibility and module loading.
- Successful boot and hardware test on each device.

The kernel is shared only if its source and build configuration correctly support both MSM8937 (land) and MSM8917 (rolex). Keep device-specific DTS and defconfigs separate.
