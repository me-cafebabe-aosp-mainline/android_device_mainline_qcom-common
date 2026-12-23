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

# Modem. rmtfs hands it its storage, tqftpserv its firmware files.
PRODUCT_PACKAGES += \
    pd-mapper \
    pd-mapper.rc \
    rmtfs \
    rmtfs.rc \
    tqftpserv \
    tqftpserv.rc

PRODUCT_VENDOR_PROPERTIES += \
    vendor.qcom.soc.enable_modem_services?=1

PRODUCT_PACKAGES += \
    qrtr-cfg
