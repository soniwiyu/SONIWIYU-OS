# Shared Xiaomi device configuration

Place a file here only when it has been verified to work for both:

- Redmi 3S / 3X (`land`, MSM8937)
- Redmi 4A (`rolex`, MSM8917)

Do not put SoC-specific BoardConfig values, kernel settings, DTB/DTBO selection, partition maps, boot parameters, panel/touch drivers, firmware paths, audio/camera configuration or device-specific init rules here.

When in doubt, keep the file under the corresponding `land/` or `rolex/` directory. This directory is a placeholder for proven common configuration; it is not a substitute for device bring-up and validation.
