# Repo manifest integration

This directory documents the local manifest required to bring SONIWIYU device and vendor projects into an AOSP checkout.

A Repo manifest must reference real repositories. Do not add guessed project URLs, nonexistent repositories, or fabricated branch names.

Before enabling a device build, publish and verify:
- The device source repository containing `land` and `rolex` device trees, or separate device repositories.
- Vendor configuration repositories that do not redistribute unlicensed proprietary blobs.
- The selected kernel repository and exact compatible revision.
- Any required hardware/common repositories.

Then add a valid XML file under the AOSP checkout's `.repo/local_manifests/` directory. The manifest should use stable project names, correct destination paths and verified revisions.

Example shape only (replace every placeholder with a real repository and revision):

```xml
<?xml version="1.0" encoding="UTF-8"?>
<manifest>
    <!-- Add only after the repository and revision have been verified. -->
    <!--
    <project
        name="OWNER/REPOSITORY"
        path="device/xiaomi/land"
        remote="github"
        revision="VERIFIED_BRANCH_OR_COMMIT" />
    -->
</manifest>
```

Do not sync a manifest containing placeholder entries.
