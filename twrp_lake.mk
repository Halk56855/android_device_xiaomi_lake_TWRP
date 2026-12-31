#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 The TWRP Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from common AOSP config
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)

# Inherit from TWRP / OrangeFox common configuration
$(call inherit-product, vendor/twrp/config/common.mk)
-include vendor/recovery/orangefox.mk

# Inherit from lake device
$(call inherit-product, device/xiaomi/lake/device.mk)

PRODUCT_DEVICE := lake
PRODUCT_NAME := twrp_lake
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Redmi 14C / POCO C75 / Redmi A3 Pro
PRODUCT_MANUFACTURER := Xiaomi

# OrangeFox UI / Theme defaults
OF_DEFAULT_THEME := dark
OF_USE_DARK_THEME := 1
OF_THEME_PREF := dark
OF_HIDE_NOTCH := 1

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
