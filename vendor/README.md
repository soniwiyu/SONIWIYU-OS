# Vendor and proprietary files

AOSP does not contain all hardware-specific Xiaomi and Qualcomm userspace components required by these legacy devices.

For each device, maintain:
- A documented extraction script or reproducible extraction instructions.
- A manifest of proprietary file paths.
- Source firmware version and checksum.
- License/redistribution notes.
- Required symlinks, permissions and destination paths.

Do not commit stock firmware archives, modem firmware, proprietary libraries or other restricted files to a public repository unless redistribution is explicitly permitted.

The public device source should allow contributors to extract required files from a legally obtained stock firmware package or device dump.
