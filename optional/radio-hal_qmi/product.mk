#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_RADIO_HAL),qmi)

PRODUCT_PACKAGES += \
    com.android.hardware.radio.qmi

endif # TARGET_RADIO_HAL
