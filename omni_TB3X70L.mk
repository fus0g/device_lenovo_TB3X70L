$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, vendor/omni/config/common.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/embedded.mk)
$(call inherit-product, device/lenovo/TB3X70L/device.mk)

PRODUCT_NAME := omni_TB3X70L
PRODUCT_DEVICE := TB3X70L
PRODUCT_BRAND := Lenovo
PRODUCT_MODEL := Lenovo TB3-X70L
PRODUCT_MANUFACTURER := LENOVO
