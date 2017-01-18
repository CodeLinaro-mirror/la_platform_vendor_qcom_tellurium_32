# Copyright (C) 2011 The Android Open-Source Project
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

# Select the SoC
$(call set_soc, qcom, msm8952)

# Add wifi controlller
$(call add_peripheral, qcom, wifi/wcn3620)

# Arm32 device.
TARGET_ARCH := arm

TARGET_NO_BOOTLOADER := false
TARGET_NO_KERNEL := false
BOOTLOADER_PLATFORM := msm8952 # use msm8952 LK configuration

TARGET_GLOBAL_CFLAGS += -mfpu=neon -mfloat-abi=softfp
TARGET_GLOBAL_CPPFLAGS += -mfpu=neon -mfloat-abi=softfp
TARGET_CPU_ABI  := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a53
TARGET_ARCH_VARIANT := armv7-a-neon

TARGET_KERNEL_ARCH := $(TARGET_ARCH)

BOARD_SYSTEMIMAGE_PARTITION_SIZE := 536870912
BOARD_USERDATAIMAGE_PARTITION_SIZE := 12884901888
BOARD_CACHEIMAGE_PARTITION_SIZE := 268435456

TARGET_USERIMAGES_USE_EXT4 := true
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_FLASH_BLOCK_SIZE := 131072

TARGET_BOARD_INFO_FILE := device/qcom/apq8076/board-info.txt

PRODUCT_COPY_FILES += \
    device/qcom/apq8076/fstab.qcom:root/fstab.${soc_name}

BOARD_SEPOLICY_DIRS += \
    device/qcom/apq8076/sepolicy

TARGET_BOARD_PLATFORM := msm8952
#add suffix variable to uniquely identify the board
TARGET_BOARD_SUFFIX := _32

TARGET_COMPILE_WITH_MSM_KERNEL := true
BOARD_USES_QCOM_HARDWARE := true

USE_CAMERA_STUB := false
BOARD_QTI_CAMERA_V2  := true

BOARD_USES_ADRENO := true
HAVE_ADRENO_SOURCE := true
HAVE_ADRENO_SC_SOURCE := true
HAVE_ADRENO_FIRMWARE := true
USE_OPENGL_RENDERER := true
TARGET_USES_C2D_COMPOSITION := true

TARGET_NO_RPC := true
TARGET_USES_ION := true

#Enable HW based full disk encryption
TARGET_HW_DISK_ENCRYPTION := true
TARGET_CRYPTFS_HW_PATH := device/qcom/common/cryptfs_hw

# Enable bluetooth
BOARD_HAVE_BLUETOOTH_QCOM := true
QCOM_BT_USE_SMD_TTY := true
BLUETOOTH_HCI_USE_MCT := true
BOARD_BLUETOOTH_BDROID_BUILDCFG_INCLUDE_DIR := device/qcom/common/bluetooth

CHROMATIX_VERSION := 0308

TARGET_USES_AOSP := false

BOARD_KERNEL_PAGESIZE := 2048
TARGET_BOOTIMG_SIGNED := true
PRODUCT_SUPPORTS_VERITY := true
ABOOT_MULTIPLE_BOOT_SLOT := true
ABOOT_DISABLE_CHARGER_DETECTION := true
ABOOT_NO_CACHE_PARTITON := true
ABOOT_GETVAR_DYNAMIC_GETTERS := true

BOOTLOADER_GCC_VERSION := arm-linux-androideabi-4.9

FIPS_MAKE_ENABLE := false
FIDO_MAKE_ENABLE := false
MDTP_MAKE_ENABLE := false
QSSP_RTIC_MAKE_ENABLE := false
QMP_MAKE_ENABLE := false
DRM_MAKE_ENABLE := false

USESECIMAGETOOL := true
# Gensecimage generation of signed apps bootloader
QTI_GENSECIMAGE_MSM_IDS := 8916
# Use signed image as default
QTI_GENSECIMAGE_SIGNED_DEFAULT := 8916
#SECIMAGE tool feature flags
export USES_SEC_POLICY_DEFAULT_SUBFOLDER_SIGN=1
export USES_SEC_POLICY_INTEGRITY_CHECK=1

# Must be defined at the end of the file
$(call add_device_packages)
