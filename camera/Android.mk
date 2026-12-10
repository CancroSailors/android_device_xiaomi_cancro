LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_SRC_FILES := \
    CameraWrapper.cpp

LOCAL_C_INCLUDES := \
    system/media/camera/include

LOCAL_SHARED_LIBRARIES := \
    libhardware liblog libcamera_client libutils libcutils

# Sailfish OS: packaged by droid-hal under /usr/libexec/droid-hybris/system/lib/hw
# and bind-mounted over /system/vendor/lib/hw by droid-config
LOCAL_MODULE_PATH := $(TARGET_OUT_SHARED_LIBRARIES)/hw
LOCAL_MODULE := camera.msm8974

LOCAL_MODULE_TAGS := optional

include $(BUILD_SHARED_LIBRARY)
