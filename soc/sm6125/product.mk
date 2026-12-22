#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Firmware
PRODUCT_PACKAGES += \
    linux_firmware_qcom-a630

# Graphics
# Adreno 610 has no hardware multiview, so Turnip reports Vulkan 1.0. HWUI
# aborts below Vulkan 1.1.
TARGET_USES_VULKAN := false
