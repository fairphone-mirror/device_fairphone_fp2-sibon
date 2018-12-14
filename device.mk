# Copyright 2018 Fairphone B.V.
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

$(warning Pulling in SIBON)

$(call inherit-product-if-exists, vendor/fairphone/fp2-sibon/device-vendor.mk)
$(call inherit-product, device/fairphone/fp2-oss/device.mk)

# Enable USB authorization in userdebug builds
ifeq ($(TARGET_BUILD_VARIANT), userdebug)
        PRODUCT_PROPERTY_OVERRIDES += ro.adb.secure=1
endif

PRODUCT_COPY_FILES += device/fairphone/fp2-sibon/twrp.fstab:recovery/root/etc/twrp.fstab
