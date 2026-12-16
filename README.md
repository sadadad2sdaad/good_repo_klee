# TWRP device tree (WIP port) — Poco X8 Pro (klee, MT6899)

Port skeleton based on [`xiaomi-mt6991-twrp/twrp_device_xiaomi_dash`](https://github.com/xiaomi-mt6991-twrp/twrp_device_xiaomi_dash) (Poco X8 Pro Max / dash, MT6991).

## Status

**Not build-tested. Not flash-tested.** This is a starting tree assembled from:
- dash device tree structure
- klee live data (FDT, vendor_boot header, partition names) collected from the real device

## What was adapted for klee

- Platform: `mt6899` (Dimensity 8500) instead of `mt6991`
- Device/codename: `klee` / POCO X8 Pro
- Vendor boot v4 offsets taken from real `vendor_boot_a` header:
  - page size 4096, header v4
  - kernel offset 0x40000000, ramdisk 0x66f00000, tags/dtb 0x47c80000
  - cmdline `bootopt=64S3,32N2,64N2 erofs.reserved_pages=64`
  - vendor_boot partition 64 MB, dtb size 447276
- Prebuilt DTB: `prebuilt/dtb/klee-stock.dtb` (copied from live `/sys/firmware/fdt`)
- fstab: physical partitions verified against klee `/dev/block/by-name`

## What is still wrong / TODO

1. **`prebuilt/platform/` is copied from dash (MT6991).** Kernel modules / first_stage_ramdisk blobs are for the wrong SoC and will likely not work on MT6899. Replace with klee's own vendor_boot/ramdisk modules.
2. **No klee prebuilt kernel image.** Dash uses `TARGET_NO_KERNEL := true` + `BOARD_USES_GENERIC_KERNEL_IMAGE := true`; confirm this works for klee.
3. **DTB**: used live FDT dump; may need the vendor_boot DTB set or device-specific dtbo handling.
4. **fstab USB controller path** is guessed/disabled — verify MTK USB node on klee.
5. **Haptics**: klee uses `awinic_haptic` (i2c 0-005a), not the same as dash.
6. **Decryption**: MTK `mitee` gatekeeper settings copied from dash; verify on klee.
7. **Touch/display** in recovery: depends on correct DTB + kernel modules.
8. Build, boot test on slot b only, keep slot a intact.

## How to build (standard TWRP)

```bash
repo init -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git -b twrp-12.1
repo sync
git clone <this tree> device/xiaomi/klee
. build/envsetup.sh
lunch twrp_klee-eng
mka vendorbootimage
```

Output: `out/target/product/klee/vendor_boot.img` (flash to `vendor_boot_b` for safe test).

## Safety

- Only flash to inactive slot (`vendor_boot_b` / `boot_b` as appropriate).
- Keep stock `boot_a/vendor_boot_a` untouched.
- Original klee images are backed up in the main project `dump/`.
