#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/tcl/odin

# Dynamic partitions support
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Shipping API level (launched on Android 10 = API 29)
PRODUCT_SHIPPING_API_LEVEL := 29

# Include fastbootd inside TWRP
PRODUCT_PACKAGES += \
    fastbootd
