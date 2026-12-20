LOCAL_PATH := $(call my-dir)

# CM13's wifi service links libwifi-hal-mt66xx when BOARD_WLAN_DEVICE=MediaTek.
# No such library exists in the tree, so provide one that reports "not supported".
include $(CLEAR_VARS)
LOCAL_MODULE := libwifi-hal-mt66xx
LOCAL_MODULE_TAGS := optional
LOCAL_C_INCLUDES += $(call include-path-for, libhardware_legacy)/hardware_legacy
LOCAL_SRC_FILES := dummy.cpp
include $(BUILD_STATIC_LIBRARY)
