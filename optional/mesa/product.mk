#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_GRAPHICS),mesa)

ifneq ($(TARGET_QCOM_SOC_FAMILY_IS_LEGACY),true)
PRODUCT_VENDOR_PROPERTIES += \
    ro.opengles.version?=196610

TARGET_MESA_SUPPORTS_VULKAN ?= true
endif

ifeq ($(TARGET_MESA_SUPPORTS_VULKAN),true)
PRODUCT_VENDOR_PROPERTIES += \
    ro.hardware.vulkan=freedreno

# skiavk needs a second graphics queue, which Turnip emulates only through
# its driconf default for the "android framework" engine. The Android build
# of Mesa enables xmlconfig, which drops the built-in driconf defaults, and
# installs no drirc files. Force the option instead.
PRODUCT_VENDOR_PROPERTIES += \
    vendor.mesa.tu.emulate.second.queue=true
endif

TARGET_USES_VULKAN ?= $(TARGET_MESA_SUPPORTS_VULKAN)

endif # TARGET_GRAPHICS
