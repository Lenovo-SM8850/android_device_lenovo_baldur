#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/lenovo/baldur

# Include the common OEM chipset BoardConfig.
include device/lenovo/sm8850-common/BoardConfigCommon.mk

# Assert
TARGET_OTA_ASSERT_DEVICE := baldur,TB323FU

# Display
TARGET_SCREEN_DENSITY := 440

# Kernel
BOOT_KERNEL_MODULES += mbhc_dlkm.ko

# Kernel modules
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(filter-out hq_ptn3222_repeater.ko usb_f_rndis.ko,$(BOARD_VENDOR_KERNEL_MODULES_LOAD))
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),haptic.ko,\
    hq_ptn3222_repeater.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),hqsysfs.ko,\
    nvt_36xxx.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),pci-msm-drv.ko,\
    nvmem_qfprom.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),qcom-pmic-ecid.ko,\
    fsa4480_sub_i2c.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),cpu_hotplug.ko,\
    bcl_soc.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),phy-generic.ko,\
    usb_f_rndis.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),wcd938x_dlkm.ko,\
    spk_id_dlkm.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_KERNEL_MODULES_LOAD),qcedev-mod_dlkm.ko,\
    nxp-nci.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(filter-out cpu_phys_log_map.ko bcl_soc.ko,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD += \
    qcom_dynamic_ramoops.ko \
    qti_pmic_glink.ko \
    qti_battery_charger.ko \
    ucsi_qti_glink.ko \
    repeater.ko \
    hq_ptn3222_repeater.ko \
    redriver.ko \
    phy-msm-m31-eusb2.ko \
    dwc3-msm.ko
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(filter-out cpu_phys_log_map.ko bcl_soc.ko lenovo_thermal_control.ko hq_ptn3222_repeater.ko wcd_usbss_i2c.ko usb_f_rndis.ko,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),haptic.ko,\
    hq_ptn3222_repeater.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),hqsysfs.ko,\
    nvt_36xxx.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),qcom-pmic-ecid.ko,\
    fsa4480_sub_i2c.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),cpu_hotplug.ko,\
    bcl_soc.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),phy-generic.ko,\
    usb_f_rndis.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),hdcp_qseecom_dlkm.ko,\
    cpu_phys_log_map.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),mac80211.ko,\
    libarc4.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call lenovo-insert-kernel-modules-before,$(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD),smmu_proxy_dlkm.ko,\
    rfkill.ko)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD += \
    wcd_usbss_i2c.ko \
    qts.ko

# Properties
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/properties/product.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# Recovery
TARGET_RECOVERY_UI_BRIGHTNESS_FILE := /sys/class/backlight/panel0-backlight/brightness
TARGET_RECOVERY_UI_MAX_BRIGHTNESS_FILE := /sys/class/backlight/panel0-backlight/max_brightness

# SEPolicy
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Verified Boot
BOARD_AVB_BOOT_ROLLBACK_INDEX := 1749081600
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := 1788566400

# Include the proprietary files BoardConfig.
include vendor/lenovo/baldur/BoardConfigVendor.mk
