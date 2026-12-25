#
# Copyright (C) 2016 The CyanogenMod Project
# Copyright (C) 2017-2018 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Inherit from common tone-common
-include device/sony/tone-common/BoardConfigCommon.mk

DEVICE_PATH := device/sony/dora

# Assert
TARGET_OTA_ASSERT_DEVICE := dora,dora_dsds,F8131,F8132

# Device Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Kernel
TARGET_KERNEL_CONFIG := tone_dora_defconfig

# Partitions
BOARD_CACHEIMAGE_PARTITION_SIZE := 268435456
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 7843348480
BOARD_USERDATAIMAGE_PARTITION_SIZE := 22187851776

# Inherit from the proprietary version
-include vendor/sony/dora/BoardConfigVendor.mk

# Sony Xperia X Performance: legacy A-only partition layout.
AB_OTA_UPDATER := false




# BEGIN LOCAL LOS22 SOURCE419
TARGET_KERNEL_SOURCE := kernel/sony/msm8996-4.19
TARGET_KERNEL_CONFIG := tone_dora_defconfig
TARGET_KERNEL_VERSION := 4.19
TARGET_PREBUILT_KERNEL := device/sony/dora/prebuilt/kernel419/Image.gz-dtb
TARGET_FORCE_PREBUILT_KERNEL := true
BOARD_KERNEL_IMAGE_NAME := Image.gz-dtb
BOARD_KERNEL_APPEND_DTBS :=
# S1Boot FOTAKernel/fastboot requires gzip ramdisk (XZ hangs before kernel boot)
BOARD_RAMDISK_USE_XZ := false
# END LOCAL LOS22 SOURCE419
