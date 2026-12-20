LOCAL_PATH := device/lenovo/TB3X70L

# stock kernel (device tree blob appended)
PRODUCT_COPY_FILES += $(LOCAL_PATH)/prebuilt/zImage:kernel

# recovery init: USB gadget with adb
PRODUCT_COPY_FILES += $(LOCAL_PATH)/recovery/root/init.recovery.mt6735.rc:root/init.recovery.mt6735.rc
PRODUCT_COPY_FILES += $(LOCAL_PATH)/prebuilt/libcrypto.so:recovery/root/sbin/libcrypto.so
