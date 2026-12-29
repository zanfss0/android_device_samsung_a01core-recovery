# OrangeFox Recovery - Samsung Galaxy A01 Core (SM-A013M)

Orange Fox Recovery Project for Samsung Galaxy A01 Core

**Status: alpha 3, unofficial.** Tested on one real SM-A013M:

| Function | Alpha 3 |
|---|---|
| Boot | Works |
| Touch, display colours, brightness | Works |
| microSD card | Works |
| Reboot to system, recovery and download | Works |
| Stock Android still boots afterwards | Yes |
| Battery percentage and clock | Not working correctly |
| ADB, MTP, Boot and EFS backup | Not tested yet |
| Restore, ZIP install, Format Data, USB OTG | Not tested yet |

## Device specifications

| | SM-A013M |
|---|---|
| Codename | `a01core` (product `a01coreub`) |
| SoC | MediaTek MT6739 |
| CPU | Quad-core Arm Cortex-A53, running a 32-bit kernel and userspace |
| GPU | PowerVR GE8100 |
| RAM | 2 GB (1 GB variants also exist) |
| Storage | 32 GB (16 GB variants also exist), microSD slot |
| Display | 5.3", 720 x 1480 |
| Rear camera | 8 MP, f/2.2, LED flash |
| Front camera | 5 MP, f/2.4 |
| Battery | 3000 mAh, Li-Ion |
| Dimensions | 141.7 x 67.5 x 8.6 mm, 150 g |
| Stock OS | Android 10 (Go edition) |
| Kernel | Linux 4.14.141 |
| Partitions | Dynamic (`super`), non-A/B, with a dedicated recovery partition |

This tree was prepared against stock firmware A013MUBS3AWC1 (binary 3, February 2023
security patch). Other variants (SM-A013F, SM-A013G, SM-M013F) are untested.

## Technical notes

- Base: OrangeFox R12.0, branch `fox_12.1`, 32-bit.
- Kernel and dtb: prebuilts from almondnguyen's TWRP tree (based on A013GXXU4AVF4 /
  A013GXXU4AVC6). GPLv2 source: https://github.com/almondnguyen/android_kernel_samsung_a01core
- dtbo: LTN (Latin America) overlays, used by the SM-A013M.
- `enxugar-ramdisk.sh`, called by OrangeFox itself, keeps the ramdisk under 16 MB.
  Alpha 2 (21.4 MB, different kernel) hung on the logo; alpha 3 (14.2 MB) boots.
  It is not known which of the two changes fixed it.
- The kernel only accepts a gzip ramdisk. The touchscreen firmware is built into the kernel.
- No decryption: encrypted `/data` from the stock ROM is unreadable until it is formatted.
- SELinux is permissive in recovery.

## Building

Sync the sources with https://gitlab.com/OrangeFox/sync (`--branch 12.1`), then run this
from the source root:

    git clone https://github.com/zanfss0/android_device_samsung_a01core-recovery device/samsung/a01core
    export ALLOW_MISSING_DEPENDENCIES=true FOX_BUILD_DEVICE=a01core LC_ALL=C
    . build/envsetup.sh
    lunch twrp_a01core-eng && mka recoveryimage

## Credits

- OrangeFox Recovery team and TeamWin
- almondnguyen: kernel source, prebuilt kernel and dtb, and the
  [a01core TWRP tree](https://github.com/almondnguyen/twrp_device_samsung_a01core)

## Licenses

Files in this tree: Apache-2.0. Kernel: GPL-2.0. OrangeFox/TWRP: GPL-3.0.
