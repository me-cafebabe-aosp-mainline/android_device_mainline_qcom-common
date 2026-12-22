# Graphics

On mainline the GPU is driven by Mesa and the kernel `msm` DRM driver.
No downstream component takes part, except for one firmware file.

**TL;DR:** Mesa `freedreno` for OpenGL ES, Mesa Vulkan only for A6xx
and newer, firmware from `linux-firmware` plus the `*_zap` file from
the downstream vendor tree.

## Mesa

| Item | Value |
|------|-------|
| Gallium driver | `freedreno` (`BOARD_MESA3D_GALLIUM_DRIVERS`) |
| Vulkan | `freedreno` Vulkan (`BOARD_MESA3D_VULKAN_DRIVERS`), **not** for legacy families |
| minigbm platform | `msm` |
| `ro.opengles.version` | `optional/mesa/product.mk` sets 3.2 when `TARGET_GRAPHICS` is `mesa`. Legacy families get it from `msm_drm_quirks` instead |
| Second graphics queue | skiavk (`TARGET_USES_VULKAN`) aborts without two graphics queues. Turnip emulates the second one through a driconf default, but the Android build of Mesa enables xmlconfig, which drops the built-in defaults. `optional/mesa/product.mk` sets `vendor.mesa.tu.emulate.second.queue=true` with Vulkan |
| Display and allocator HALs | The common options; see the common [optional modules](../../common/docs/CHOOSING_OPTIONAL_MODULES.md) |

### Why no Vulkan on legacy families

Mesa has stated that it will never implement Vulkan for GPUs older
than A6xx. Some of the oldest GPUs did not get Vulkan in the downstream
stack either. So `qcom-common` adds the freedreno Vulkan driver only
when `TARGET_QCOM_SOC_FAMILY_IS_LEGACY` is not `true` (the `apq*` and
`msm*` families).

### No Vulkan rendering for apps on Adreno 610

Turnip reports Vulkan 1.0 for GPUs without hardware multiview, such as
Adreno 610. HWUI needs Vulkan 1.1, and every app that draws aborts with
`physDeviceProperties.apiVersion < VK_MAKE_VERSION(1, 1, 0)`. Set
`TARGET_USES_VULKAN := false` in `soc/<family>/product.mk`, so HWUI
draws with OpenGL ES. The Vulkan driver stays installed.

## GPU firmware

| File | Source | Packaged as |
|------|--------|-------------|
| Command processor and power management (`*_sqe`, `*_gmu`, ...) | `linux-firmware` (`external/linux-firmware-mainline`) | `linux_firmware_qcom-a530`, `linux_firmware_qcom-a630`, ... in `soc/<family>/product.mk` |
| `*_zap` (zap shader) | **The downstream vendor tree.** The only GPU part that has to be borrowed | Device `device.mk`, for example `a615_zap.elf` copied to `<firmware dir>/a615_zap.mbn` |

The zap file goes where the device DTS `firmware-name` says. See
[FIRMWARE.md](FIRMWARE.md).

## `msm_drm_quirks`

A small service for legacy families (`services/msm_drm_quirks`). It
reads the GPU id with the `msm` DRM ioctls and sets the OpenGL ES
version and the workaround properties that Mesa and minigbm need.

| Step | What |
|------|------|
| 1 | At `init`, the graphics allocator services are stopped |
| 2 | At `early-boot`, wait for `/dev/dri/card0`, start `vendor.msm_drm_quirks` |
| 3 | It sets `vendor.qcom.soc.msm_drm.chip_id` and `.gpu_id` |
| 4 | It sets `vendor.qcom.soc.msm_drm.gles_version`: ES 2.0 below id 300, 3.0 for 3xx, 3.2 from 400, the levels Mesa freedreno advertises. With `ro.hardware.egl=mesa`, `init.mainline.qcom.rc` copies it to `ro.opengles.version` |
| 5 | Adreno 5xx (id 500 to 599): `vendor.mesa.fd.mesa.debug=sysmem` |
| 6 | Ids below 600: `vendor.minigbm.avoid_ubwc=true` |
| 7 | When it stops, the allocator services are enabled again, so the allocator starts with the properties already set |

## Troubleshooting

| Symptom | Check |
|---------|-------|
| No `/dev/dri/card0` | The `msm` and panel modules in `modules.load.basic`; [KERNELS.md](KERNELS.md) |
| GPU does not start | The `*_zap` file and the `linux-firmware` files in the kernel log |
| Graphics corruption on A5xx | `vendor.mesa.fd.mesa.debug` and `vendor.minigbm.avoid_ubwc` were set |
| RenderThread aborts in `VulkanManager::setupDevice` with `queueCount < kRequestedQueueCount`, boot loops | `vendor.mesa.tu.emulate.second.queue` is `true` |
