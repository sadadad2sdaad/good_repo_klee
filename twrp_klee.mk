# SPDX-License-Identifier: Apache-2.0
DEVICE_PATH := device/xiaomi/klee
PRODUCT_DEVICE := klee
PRODUCT_NAME := twrp_klee
PRODUCT_BRAND := POCO
PRODUCT_MODEL := POCO X8 Pro
PRODUCT_MANUFACTURER := Xiaomi

$(call inherit-product, $(DEVICE_PATH)/device.mk)
