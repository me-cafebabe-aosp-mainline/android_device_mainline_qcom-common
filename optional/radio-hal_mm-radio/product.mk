#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_RADIO_HAL),mm-radio)

PRODUCT_PACKAGES += \
    mm_udev_rules_qcom_soc \
    qmi-proxy.vendor \
    qrtr-lookup

endif # TARGET_RADIO_HAL
