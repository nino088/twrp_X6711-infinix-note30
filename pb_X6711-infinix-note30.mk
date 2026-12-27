#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 PitchBlack Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Installs gsi keys into ramdisk, to boot a developer GSI with verified boot (if present in build tree)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/gsi_keys.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/developer_gsi_keys.mk)

# Inherit from X6711-infinix-note30 device
$(call inherit-product, device/infinix/X6711-infinix-note30/device.mk)

# Inherit some common PBRP stuff.
$(call inherit-product-if-exists, vendor/pb/config/common.mk)

PRODUCT_DEVICE := X6711-infinix-note30
PRODUCT_NAME := pb_X6711-infinix-note30
PRODUCT_BRAND := Infinix
PRODUCT_MODEL := Infinix X6711 note30
PRODUCT_MANUFACTURER := infinix

PRODUCT_GMS_CLIENTID_BASE := android-infinix
