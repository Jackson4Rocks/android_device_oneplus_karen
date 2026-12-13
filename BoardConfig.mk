#
# Copyright (C) 2021 Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

DEVICE_PATH := device/oneplus/karen

# Inherit from oplus mt6893-common
include device/oplus/mt6893-common/BoardConfigCommon.mk

# Assertation
TARGET_OTA_ASSERT_DEVICE := karen,OP557AL1

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := k6893v1_64

# Boot partition has recovery (A/B device without a recovery partition,
# as in stock; see vendor fstab in the stock dump which has no
# /recovery entry)
TARGET_NO_RECOVERY := true
BOARD_USES_RECOVERY_AS_BOOT := true

# CPU (Dimensity 1300: 1xA78 + 3xA78 + 4xA55)
TARGET_CPU_VARIANT := cortex-a78
TARGET_2ND_CPU_VARIANT := cortex-a55

# Kernel (4.19, from kernel/oplus/mt6893; see lineage.dependencies)
TARGET_KERNEL_CONFIG := mt6893_defconfig
BOARD_KERNEL_CMDLINE += androidboot.init_fatal_reboot_target=recovery

# Use the host (LineageOS 23.2) default kernel clang instead of the
# clang-r522817 pinned by mt6893-common (that prebuilt no longer exists
# in the Android 16 tree).
TARGET_KERNEL_CLANG_VERSION :=
TARGET_KERNEL_CLANG_COMPILE := true

# Partitions (karen-specific sizes; boot.img in stock is 64 MiB,
# super/main sizes from lpdump of stock firmware)
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_SUPER_PARTITION_SIZE := 12348030976
BOARD_MAIN_SIZE := 12345933824
BOARD_MAIN_PARTITION_LIST := vendor system system_ext product odm

# Prebuilt DTBO (from stock CPH2401 firmware dump; 10 entries)
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img

# Recovery (karen fstab: see rootdir/etc/fstab.mt6893)
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.mt6893

# Init
TARGET_INIT_VENDOR_LIB := //$(DEVICE_PATH):init_oneplus_karen
TARGET_RECOVERY_DEVICE_MODULES := init_oneplus_karen

# Sepolicy (in addition to mt6893-common/sepolicy_vndr from BoardConfigCommon)
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private
BOARD_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# inherit from the proprietary version (optional at parse time so
# `breakfast karen` works before blobs are extracted; the vendor
# tree must be generated with ./extract-files.sh before building)
-include vendor/oneplus/karen/BoardConfigVendor.mk
