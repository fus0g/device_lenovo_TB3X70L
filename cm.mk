# Inherit device configuration
$(call inherit-product, device/lenovo/TB3X70L/device.mk)

# Inherit some common CM stuff
$(call inherit-product, vendor/cm/config/common_full_tablet_wifionly.mk)

PRODUCT_NAME := cm_TB3X70L
PRODUCT_DEVICE := TB3X70L
PRODUCT_BRAND := Lenovo
PRODUCT_MODEL := Lenovo TB3-X70L
PRODUCT_MANUFACTURER := LENOVO
PRODUCT_RELEASE_NAME := TB3X70L
