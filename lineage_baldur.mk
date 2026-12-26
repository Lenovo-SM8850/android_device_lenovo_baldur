#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Wi-Fi Display, we ship our own WfdCommon
TARGET_PROVIDES_WFD := true

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit from the device
$(call inherit-product, device/lenovo/baldur/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

PRODUCT_NAME := lineage_baldur
PRODUCT_DEVICE := baldur
PRODUCT_MANUFACTURER := LENOVO
PRODUCT_BRAND := Lenovo
PRODUCT_MODEL := TB323FU

PRODUCT_GMS_CLIENTID_BASE := android-lenovo

PRODUCT_CHARACTERISTICS := tablet

PRODUCT_SYSTEM_NAME := TB323FU_PRC
PRODUCT_SYSTEM_DEVICE := TB323FU

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="TB323FU-user 17 CQ2A.260712.001 89 release-keys" \
    BuildFingerprint=Lenovo/TB323FU_PRC/TB323FU:17/CQ2A.260712.001/ZUXOS_2.5.10.084_261119_PRC:user/release-keys \
    BuildFlavor=qssi_64-user \
    BuildHostname=hq-wh-slave-2-062 \
    BuildId=CQ2A.260712.001 \
    BuildSystemFingerprint=Lenovo/TB323FU_PRC/TB323FU:17/CQ2A.260712.001/ZUXOS_2.5.10.084_261119_PRC:user/release-keys \
    BuildUsername=buildslave \
    DeviceName=TB323FU \
    DeviceProduct=TB323FU_PRC

PRODUCT_PRODUCT_PROPERTIES += \
    ro.product.name=TB323FU_PRC
