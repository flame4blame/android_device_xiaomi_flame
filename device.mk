#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# API levels
BOARD_SHIPPING_API_LEVEL := 31
PRODUCT_SHIPPING_API_LEVEL := 34

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/audio/audio_policy_volumes.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_volumes.xml \
    $(LOCAL_PATH)/audio/mixer_paths_ravelin_qrd.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_ravelin/mixer_paths_ravelin_qrd.xml \
    $(LOCAL_PATH)/audio/resourcemanager_ravelin_qrd.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_ravelin/resourcemanager_ravelin_qrd.xml \
    $(LOCAL_PATH)/audio/usecaseKvManager.xml:$(TARGET_COPY_OUT_VENDOR)/etc/usecaseKvManager.xml

# Boot animation
TARGET_SCREEN_HEIGHT := 1640
TARGET_SCREEN_WIDTH := 720

# Overlay
PRODUCT_PACKAGES += \
    FrameworkResFlame \
    SettingsProviderResFlamePoco \
    SettingsProviderResFlameRedmi \
    SettingsProviderResFlameRedmiCN \
    SystemUIResFlame \
    WifiResFlamePoco \
    WifiResFlameRedmi \
    WifiResFlameRedmiCN

# Rootdir
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/init.flame.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.flame.rc

# System properties
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/properties/sku/,$(TARGET_COPY_OUT_ODM)/etc)

# Inherit from xiaomi sm4450-common
$(call inherit-product, device/xiaomi/sm4450-common/common.mk)

# Include the proprietary files flame-vendor.mk.
$(call inherit-product, vendor/xiaomi/flame/flame-vendor.mk)
