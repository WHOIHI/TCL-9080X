#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/gsi_keys.mk)

# Inherit TWRP common configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit device configuration
$(call inherit-product, device/tcl/odin/device.mk)

PRODUCT_DEVICE := odin
PRODUCT_NAME := twrp_odin
PRODUCT_BRAND := TCL
PRODUCT_MODEL := TCL TAB 10s (9080G/9080X)
PRODUCT_MANUFACTURER := TCL

PRODUCT_GMS_CLIENTID_BASE := android-alcatel

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="vnd_odin-user 11 RP1A.200720.011 8J16 release-keys"

BUILD_FINGERPRINT := TCL/9080G_EEA/Odin:11/RP1A.200720.011/8J16:user/release-keys
