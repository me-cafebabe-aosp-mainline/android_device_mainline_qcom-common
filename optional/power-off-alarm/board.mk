#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_USES_POWEROFF_ALARM),true)

BOARD_VENDOR_SEPOLICY_DIRS += \
    hardware/mainline/qcom/power-off-alarm/sepolicy/vendor

endif # TARGET_USES_POWEROFF_ALARM
