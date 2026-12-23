# BakaSU 35341 (v1.0.0) + SUSFS v2.4.0 for iQOO Neo8 (PD2301)

适用于 vivo iQOO Neo8（型号 V2301A，代号 PD2301，SM8475）OriginOS 6 / Android 16，系统版本 `PD2301_A_16.3.17.0.W10.V000L1`。

## 版本信息

| 项目 | 版本 |
| --- | --- |
| 内核 | Linux 5.10.246-gki-g8c3d0d7851ff |
| 管理器 | BakaSU 35341（v1.0.0-5a0e8dd6，UAPI 7） |
| SUSFS | v2.4.0，内置内核 |
| 管理器包名 | com.resukisu.resukisu |

## 目录结构

- `AnyKernel3/`：AnyKernel3 刷机脚本模板，已适配 iQOO Neo8（`PD2301 / PD2301A / V2301A`）
- `manager-kernel/`：管理器内核端源码
- `susfs/`：SUSFS 内核补丁与源码
- `config/`：对应内核配置
- `patches/`：必要的适配补丁

## 说明

- 内核基于 vivo 官方 SM8475 Android 16 源码（16.3.17.0）。
- 管理器内核代码来自 BakaSU 提交 `5a0e8dd6`（v1.0.0），放在 `manager-kernel/`，构建时作为主线的 `drivers/kernelsu` 使用。
- `patches/0001-fix-susfs-header-include.patch` 修复了同时启用 `CONFIG_KSU_SUSFS_SUS_PATH` 且未启用 `CONFIG_KSU_SUSFS_PRIORITY_UID_FILTER` 时的头文件包含问题，`manager-kernel/` 中已包含修复后的文件。
- SUSFS 源码位于 `susfs/kernel_patches/`，对应 `simonpunk/susfs4ksu` 的 `gki-android12-5.10` 分支。
- `config/pd2301_16.3.17.0.config` 是实际编译使用的完整内核配置。
- 开启的 SUSFS 功能：SUS_PATH、SUS_MOUNT、SUS_KSTAT、SUS_MAP、SPOOF_UNAME、SPOOF_CMDLINE_OR_BOOTCONFIG、OPEN_REDIRECT、HIDE_KSU_SUSFS_SYMBOLS。

## 构建提示

1. 准备 vivo `android_16.0_kernel_SM8475` 源码树。
2. 将 `manager-kernel/` 放入 `drivers/kernelsu`（或建立软链接）。
3. 应用 `susfs/kernel_patches/50_add_susfs_in_gki-android12-5.10.patch`，并复制 `susfs.c`、`susfs.h`、`susfs_def.h`。
4. 使用 `config/pd2301_16.3.17.0.config` 作为 `.config`，执行 `olddefconfig`。
5. 使用 Clang 12.0.5 / LLD 12.0.5 构建 `Image`，再把 `Image` 放入 `AnyKernel3/` 打包即可。

## 许可与致谢

- AnyKernel3：osm0sis 及贡献者（GPL-2.0）
- BakaSU：Baka-SU/BakaSU（GPL-2.0）
- SUSFS：simonpunk/susfs4ksu（GPL-2.0）
- 本目录仅包含源码与脚本，不包含编译产物。
