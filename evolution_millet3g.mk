#
# Copyright (C) 2014-2016 The CyanogenMod Project
# Copyright (C) 2017 The LineageOS Project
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

# Inherit the Evolution X common configuration (provided by vendor/evolution/config/common_full_phone.mk in the Evolution X tree).
$(call inherit-product, vendor/evolution/config/common_full_phone.mk)

$(call inherit-product, device/samsung/millet3g/full_millet3g.mk)

PRODUCT_DEVICE := millet3g
PRODUCT_NAME := evolution_millet3g

PRODUCT_GMS_CLIENTID_BASE := android-samsung
