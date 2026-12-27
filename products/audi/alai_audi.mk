#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

ifeq (alai_audi,$(TARGET_PRODUCT))

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Inherit from the custom device configuration.
$(call inherit-product, device/oneplus/audi/device.mk)

WITH_BCR := true
LUNARIS_BUILD_TYPE := Official

# Inherit from the AOSPA configuration.
WITH_GMS ?= true
LUNARIS_CLO_MAINTAINER := SATHIYA_SENPAI
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

PRODUCT_BRAND := OnePlus
PRODUCT_DEVICE := audi
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_MODEL := PJF110
PRODUCT_NAME := alai_audi

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

# Boot animation resolution.
TARGET_BOOT_ANIMATION_RES := 1080

# Alai
TARGET_CUSTOM_UDFPS := true
TARGET_ENABLE_BLUR := true
TARGET_SUPPORTED_REFRESH_RATES := 60,90,120
TARGET_OPTIMIZED_DEXOPT := true
SURFACE_FLINGER_BOOST := true
HBM_SUPPORTED := true
HBM_NODE := /sys/class/backlight/panel0-backlight/hbm_mode
BYPASS_CHARGE_SUPPORTED := true

PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceName=OP5CFBL1 \
    DeviceProduct=PJF110 \
    SystemDevice=OP5CFBL1 \
    SystemName=PJF110

endif
