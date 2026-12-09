#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/lenovo/baldur

# Include the common OEM chipset BoardConfig.
include device/lenovo/sm8850-common/BoardConfigCommon.mk

# Assert
TARGET_OTA_ASSERT_DEVICE := baldur,TB323FU

# Camera
include device/lenovo/zuicamera/BoardConfig.mk
include vendor/lenovo/zuicamera/baldur/BoardConfigVendor.mk

# Display
TARGET_SCREEN_DENSITY := 440

# Kernel
BOOT_KERNEL_MODULES += mbhc_dlkm.ko

# Kernel modules
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(filter-out hq_ptn3222_repeater.ko usb_f_rndis.ko hdmi_dlkm.ko,$(BOARD_VENDOR_KERNEL_MODULES_LOAD))
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),haptic.ko,\
    hq_ptn3222_repeater.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),hqsysfs.ko,\
    nvt_36xxx.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),phy-qcom-eusb2-repeater.ko,\
    dwc_pcie_pmu.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),qcom-pmic-ecid.ko,\
    fsa4480_sub_i2c.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),phy-generic.ko,\
    usb_f_rndis.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),cnss2.ko,\
    wonder.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),wcd938x_dlkm.ko,\
    spk_id_dlkm.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),btpower.ko,\
    hdmi_dlkm.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD),qcom_llcc_pmu.ko,\
    nvmem_qfprom.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(filter-out hq_ptn3222_repeater.ko nvmem_qfprom.ko wcd_usbss_i2c.ko usb_f_rndis.ko hdcp_qseecom_dlkm.ko mac80211.ko smmu_proxy_dlkm.ko tmecom-intf_dlkm.ko tz_log_dlkm.ko,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),qcom_llcc_pmu.ko,\
    nvmem_qfprom.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),crm-v2.ko,\
    hdcp_qseecom_dlkm.ko \
    libarc4.ko \
    mac80211.ko \
    rfkill.ko \
    smmu_proxy_dlkm.ko \
    tmecom-intf_dlkm.ko \
    tz_log_dlkm.ko \
    wcd_usbss_i2c.ko \
    qts.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),haptic.ko,\
    hq_ptn3222_repeater.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),hqsysfs.ko,\
    nvt_36xxx.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),phy-qcom-eusb2-repeater.ko,\
    dwc_pcie_pmu.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),qcom-pmic-ecid.ko,\
    fsa4480_sub_i2c.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),phy-generic.ko,\
    usb_f_rndis.ko)

# Properties
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/properties/product.prop
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/properties/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# Recovery
TARGET_RECOVERY_UI_BRIGHTNESS_FILE := /sys/class/backlight/panel0-backlight/brightness
TARGET_RECOVERY_UI_MAX_BRIGHTNESS_FILE := /sys/class/backlight/panel0-backlight/max_brightness

# SEPolicy
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Verified Boot
BOARD_AVB_BOOT_ROLLBACK_INDEX := 1772668800
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := 1793836800

# Include the proprietary files BoardConfig.
include vendor/lenovo/baldur/BoardConfigVendor.mk
