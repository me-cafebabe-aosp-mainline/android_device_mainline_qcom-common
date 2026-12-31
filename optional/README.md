# README.md - device/mainline/qcom-common/optional

Important note: The components in `hardware/mainline/qcom-experimental` are experimental,
which are less guaranteed to work properly for other devices or SoCs.

## Boot control HAL

### TARGET_BOOT_HAL
| Value | Directory | Description |
|-------|-----------|-------------|
| qcom-caf-aidl | boot-hal_qcom-caf-aidl | Downstream boot control HAL from hardware/qcom-caf/bootctrl |

## GNSS

### TARGET_GNSS_HAL
| Value | Directory | Description |
|-------|-----------|-------------|
| qmi-loc | gnss-hal_qmi-loc | A GNSS HAL that talks QMI LOC to the modem over QRTR, was originally made for MSM8953 SoC. Located at `hardware/mainline/qcom-experimental/interfaces/gnss/qmi-loc`. |
| kona | gnss-hal_kona | A GNSS HAL that was originally made for SM8250 (`kona`) SoC. See `hardware/mainline/qcom-experimental/interfaces/gnss/kona/README.md`. |

## Power-off alarm

### TARGET_USES_POWEROFF_ALARM
| Value | Directory | Description |
|-------|-----------|-------------|
| true | power-off-alarm | RTC alarm for DeskClock. See `hardware/mainline/qcom/power-off-alarm/README.md` |

## Radio

### TARGET_RADIO_HAL
| Value | Directory | Description |
|-------|-----------|-------------|
| qmi | radio-hal_qmi | Pure-QMI AIDL v5 Radio HAL over QRTR (Rust APEX). See `hardware/mainline/qcom-experimental/radio/README.md`, was primarily tested on SM8250 SoC. |
| qrild | radio-hal_qrild | A fork of [aospm qrild](https://github.com/aospm/qrild), located at `hardware/mainline/aospm/qrild`, was primarily tested on SDM845 and SDM429 SoC. |

## Time

### TARGET_USES_TIMEKEEP
| Value | Directory | Description |
|-------|-----------|-------------|
| true | timekeep | Sony Timekeep HAL for devices that can't update RTC via the kernel |

## USB

### TARGET_USB_HAL
| Value | Directory | Description |
|-------|-----------|-------------|
| qti | usb-hal_qti | Downstream USB HAL from `vendor/qcom/opensource/usb` |

### TARGET_USB_GADGET_HAL
| Value | Directory | Description |
|-------|-----------|-------------|
| qti | usb-gadget-hal_qti | Downstream USB Gadget HAL from `vendor/qcom/opensource/usb` |

### TARGET_USB_INIT_SCRIPT
| Value | Directory | Description |
|-------|-----------|-------------|
| qti | usb-init-script_qti | Downstream USB init script from `vendor/qcom/opensource/usb` |
