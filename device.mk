LOCAL_PATH := device/lenovo/TB3X70L

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay
PRODUCT_AAPT_CONFIG := normal large xlarge
PRODUCT_AAPT_PREF_CONFIG := hdpi
PRODUCT_CHARACTERISTICS := tablet

# Kernel + ramdisk files from stock
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/kernel:kernel \
    $(LOCAL_PATH)/rootdir/fstab.mt6735:root/fstab.mt6735 \
    $(LOCAL_PATH)/rootdir/ueventd.mt6735.rc:root/ueventd.mt6735.rc \
    $(LOCAL_PATH)/rootdir/init.mt6735.rc:root/init.mt6735.rc \
    $(LOCAL_PATH)/rootdir/init.mt6735.usb.rc:root/init.mt6735.usb.rc \
    $(LOCAL_PATH)/rootdir/init.project.rc:root/init.project.rc \
    $(LOCAL_PATH)/rootdir/init.common_svc.rc:root/init.common_svc.rc \
    $(LOCAL_PATH)/rootdir/init.modem.rc:root/init.modem.rc \
    $(LOCAL_PATH)/rootdir/init.c2k.rc:root/init.c2k.rc \
    $(LOCAL_PATH)/rootdir/init.aee.rc:root/init.aee.rc \
    $(LOCAL_PATH)/rootdir/init.trace.rc:root/init.trace.rc \
    $(LOCAL_PATH)/rootdir/init.xlog.rc:root/init.xlog.rc

# Hardware feature permissions
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:system/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.wifi.direct.xml:system/etc/permissions/android.hardware.wifi.direct.xml \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:system/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:system/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.usb.host.xml:system/etc/permissions/android.hardware.usb.host.xml \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:system/etc/permissions/android.hardware.usb.accessory.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:system/etc/permissions/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.hardware.audio.output.xml:system/etc/permissions/android.hardware.audio.output.xml

PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=240 \
    ro.sf.hwrotation=90 \
    persist.sys.usb.config=mtp,adb \
    ro.adb.secure=0 \
    ro.secure=0

PRODUCT_PACKAGES += libxlog

# Vendor blobs
$(call inherit-product-if-exists, vendor/lenovo/TB3X70L/TB3X70L-vendor.mk)

# Userspace libraries the stock vendor blobs link against (stock ships them, CM13 only builds them on request)
PRODUCT_PACKAGES += \
    libion \
    libtinyalsa \
    libtinyxml \
    libtinycompress \
    libalsautils \
    libaudio-resampler \
    libfs_mgr \
    libcurl \
    libjhead \
    libjni_eglfence \
    libjni_filtershow_filters \
    libjni_jpegstream

# Optional pre-authorized host adb key (ramdisk /adb_keys). Put your own adbkey.pub at rootdir/adb_keys; not committed.
ifneq ($(wildcard $(LOCAL_PATH)/rootdir/adb_keys),)
PRODUCT_COPY_FILES += $(LOCAL_PATH)/rootdir/adb_keys:root/adb_keys
endif

# Dalvik heap sizing for a 10" xhdpi 2 GB tablet
$(call inherit-product, frameworks/native/build/tablet-10in-xhdpi-2048-dalvik-heap.mk)


# Resource overlays (on-screen navigation bar)
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Camcorder / camera quality profiles (the Camera app needs at least one supported video quality)
PRODUCT_COPY_FILES += $(LOCAL_PATH)/configs/media_profiles.xml:system/etc/media_profiles.xml

# Stock codec list with the broken MediaTek hardware VP9 decoder disabled (see the comment inside the file)
PRODUCT_COPY_FILES += $(LOCAL_PATH)/configs/media_codecs_mediatek_video.xml:system/etc/media_codecs_mediatek_video.xml

# Wi-Fi: CM13 only builds the supplicant when the device asks for it
PRODUCT_PACKAGES += \
    wpa_supplicant \
    wpa_supplicant.conf \
    libwpa_client \
    hostapd


# MediaTek MT6605 NFC: stock NFC app, repaired for CM13 (dex recovered from the odex, un-quickened, re-signed with the platform key)
PRODUCT_COPY_FILES += \
    vendor/lenovo/TB3X70L/nfc/Nfc.apk:system/priv-app/Nfc/Nfc.apk \
    vendor/lenovo/TB3X70L/nfc/lib/arm64/libmtknfc_dynamic_load_jni.so:system/priv-app/Nfc/lib/arm64/libmtknfc_dynamic_load_jni.so \
    vendor/lenovo/TB3X70L/nfc/lib/arm64/libnfc_mt6605_jni.so:system/priv-app/Nfc/lib/arm64/libnfc_mt6605_jni.so
