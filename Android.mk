LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),TB3X70L)
include $(call all-makefiles-under,$(LOCAL_PATH))
endif
