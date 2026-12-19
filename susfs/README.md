# SUSFS v2.4.0

Kernel-side SUSFS source and patches for the `gki-android12-5.10` branch.

- Upstream: `simonpunk/susfs4ksu`
- Branch: `gki-android12-5.10`
- Snapshot commit: `cfa08c385724de6a7c172a0e024b69ca3cd92953`
- Features: SUS_PATH, SUS_MOUNT, SUS_KSTAT, SUS_MAP, SPOOF_UNAME, SPOOF_CMDLINE_OR_BOOTCONFIG, OPEN_REDIRECT, HIDE_KSU_SUSFS_SYMBOLS

`kernel_patches/fs/susfs.c`, `kernel_patches/include/linux/susfs.h` and
`kernel_patches/include/linux/susfs_def.h` are copied into the kernel tree before building.
