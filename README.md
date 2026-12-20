# TWRP device tree for Lenovo Tab3 10 Plus (TB3-X70L)

Minimal TWRP device tree for the Lenovo TB3-X70L (MediaTek MT8735A / `mt6735`, Android 6.0 stock).

- Builds with the TWRP minimal manifest, branch `twrp-6.0` (reported version 3.7.0_9).
- Uses the **stock prebuilt kernel** (`prebuilt/zImage`, taken from the stock `recovery.img`, DTB appended). No kernel source is used.
- Codename is `TB3X70L` (no hyphen: `lunch` splits on hyphens). The OTA assert also accepts `TB3-X70L` and `hq8735_6t_b2b`.
- Touch panel is landscape (0-1920 x 0-1200) while the framebuffer is portrait (1200x1920), hence `RECOVERY_TOUCHSCREEN_SWAP_XY` + `FLIP_X`.
- `prebuilt/libcrypto.so` is built from the same tree and copied into the ramdisk, because TWRP would otherwise exit at start with `libcrypto.so not found`.

## Build
```
export ALLOW_MISSING_DEPENDENCIES=true LC_ALL=C
source build/envsetup.sh
lunch omni_TB3X70L-eng
make -j$(nproc) recoveryimage
```
If you change a board flag, delete `out/target/product/TB3X70L/obj/SHARED_LIBRARIES/libminuitwrp_intermediates` first, or the change is not picked up.

## Test without flashing
```
adb reboot bootloader
fastboot boot recovery.img
```

## Status
Works from RAM: touch, brightness, mount (system read-only), backup, file manager, MTP, adb, battery/clock.
Not tested: flashing to the recovery partition (Lenovo's LK has a recovery integrity check), external SD / USB OTG.
