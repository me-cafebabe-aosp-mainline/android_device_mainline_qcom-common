#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_USES_POWEROFF_ALARM),true)

PRODUCT_PACKAGES += \
    org.mainline.qcom.poweroffalarm

PRODUCT_SOONG_NAMESPACES += \
    hardware/mainline/qcom/power-off-alarm

endif # TARGET_USES_POWEROFF_ALARM
