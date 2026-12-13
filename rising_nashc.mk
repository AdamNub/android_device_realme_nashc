#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device
$(call inherit-product, device/realme/nashc/device.mk)

# Inherit some common Lineage & RisingOS stuff
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
$(call inherit-product-if-exists, vendor/rising/config/rising.mk)

# RisingOS Flags
WITH_GMS := false
RISING_MAINTAINER := Adam
RISING_CHIPSET := Helio_G95
TARGET_BOOT_ANIMATION_RES := 1080
TARGET_USES_MINI_GAPPS := false

# Device Identifier
PRODUCT_NAME := rising_nashc
PRODUCT_DEVICE := nashc
PRODUCT_BRAND := realme
PRODUCT_MODEL := RMX3085
PRODUCT_MANUFACTURER := realme

PRODUCT_GMS_CLIENTID_BASE := android-oppo

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="RMX3085-user 13 TP1A.220905.001 R.13d418c-34a62_34a63 release-keys" \
    BuildFingerprint=realme/RMX3085/RMX3085L1:13/TP1A.220905.001/R.13d418c-34a62_34a63:user/release-keys \
    DeviceName=RMX3085 \
    DeviceProduct=RMX3085 \
    SystemDevice=RMX3085 \
    SystemName=RMX3085

PRODUCT_SYSTEM_PROPERTIES += \
    ro.build.product=nashc
