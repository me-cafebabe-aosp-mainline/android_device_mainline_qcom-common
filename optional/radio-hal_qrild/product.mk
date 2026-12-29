#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_RADIO_HAL),qrild)

PRODUCT_PACKAGES += \
    com.android.hardware.radio.qrild

endif # TARGET_RADIO_HAL
