# Lenovo Tab3 10 Plus (TB3-X70L) - CyanogenMod 13 (Android 6.0.1) device tree

MT8735A / mt6735, stock 3.18.19 prebuilt kernel, MT6630 Wi-Fi/BT. Build: `lunch cm_TB3X70L-userdebug && make bacon`.
Branch `twrp-6.0` of this repo holds the TWRP tree.

Needs proprietary files from the stock ROM: run `extract-files.sh` (list in `proprietary-files.txt`).
Optional: copy your `adbkey.pub` to `rootdir/adb_keys` to pre-authorize adb.

## Source patches outside this tree (apply with `git apply` in the named repo)
- `patches/system_core-libcutils-xlog.patch` -> `system/core` (stub `__xlog_buf_printf` for MTK libs)
- `patches/frameworks_av-libmedia-mtk-audiosystem.patch` -> `frameworks/av` (voice-unlock AudioSystem stubs)

## Working: boot, touch, display, nav bar overlay, Wi-Fi, mic, camera, audio HAL loads
## Known issues
- NFC (MT6605) uses the stock MediaTek NFC app, repaired for CM13: dex recovered from the odex, un-quickened (8 `String.getBytes` call sites), re-signed with the platform key and stored uncompressed. Lives in `vendor/lenovo/TB3X70L/nfc/`.
- MediaTek hardware VP9 decoder is disabled in `configs/media_codecs_mediatek_video.xml` (corrupt frames in Chromium); VP9 uses the software decoder. H.264 hardware decode is fine.
- Wi-Fi HAL is a stub (non-fatal). SELinux permissive. Hardware overlays not used (GPU composition).
- IMPORTANT: never let vold manage the internal eMMC (`msdc0`); the stock fstab entry made CM repartition and wipe the GPT.
