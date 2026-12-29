#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_GNSS_HAL),kona)

PRODUCT_PACKAGES += \
    com.android.hardware.gnss.kona

endif # TARGET_GNSS_HAL
