#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_GNSS_HAL),qmi-loc)

PRODUCT_PACKAGES += \
    android.hardware.gnss-service.qmi-loc \
    android.hardware.location.gps.prebuilt.xml

endif # TARGET_GNSS_HAL
