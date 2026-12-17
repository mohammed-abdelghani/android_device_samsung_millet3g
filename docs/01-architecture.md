<!-- SPDX-License-Identifier: Apache-2.0 -->

# Architecture — android_device_samsung_millet3g

<a id="english"></a>
## English

## Purpose

This document describes how the files in this repository participate in an Android build for `millet3g`. It covers only what is present in this repository; kernel and vendor-repository internals are documented in their own repositories.

## Repository components

| Path | Role |
| ---- | ---- |
| `AndroidProducts.mk` | Registers the lunch choices `evolution_millet3g-user`, `-userdebug`, and `-eng` through `COMMON_LUNCH_CHOICES`. |
| `BoardConfig.mk` | Board-level configuration: includes `device/samsung/millet3g-common/BoardConfigCommon.mk`, sets `TARGET_OTA_ASSERT_DEVICE` to `millet,millet3g`, selects the `millet3g*` kernel defconfigs, declares `manifest.xml` via `DEVICE_MANIFEST_FILE`, includes `$(COMMON_PATH)/radio/single/board.mk` for the RIL radio configuration, and inherits `vendor/samsung/millet3g/BoardConfigVendor.mk`. |
| `device.mk` | Product contents: adds `android.hardware.vibrator@1.0-impl`, the device overlay path, the Soong namespace, and inherits `vendor/samsung/millet3g/millet3g-vendor.mk` plus `device/samsung/millet3g-common/millet.mk`. |
| `evolution_millet3g.mk` | Evolution X (Android 11) product definition: inherits `full_millet3g.mk`, sets `PRODUCT_DEVICE := millet3g`, `PRODUCT_NAME := evolution_millet3g`, and `PRODUCT_GMS_CLIENTID_BASE := android-samsung`. |
| `millet3g.mk` | Generic product definition: same structure with `PRODUCT_NAME := millet3g`; kept for generic builds. |
| `full_millet3g.mk` | Full product definition: inherits `full_base_telephony.mk` and `device.mk`, sets `PRODUCT_NAME := full_millet3g`, `PRODUCT_DEVICE := millet3g`, `PRODUCT_MODEL := SM-T331`. |
| `manifest.xml` | HIDL manifest declaring `android.hardware.vibrator` version 1.0, interface `IVibrator`, instance `default`, transport `passthrough`. Referenced from `BoardConfig.mk` via `DEVICE_MANIFEST_FILE`. |
| `device-proprietary-files.txt` | Blob list consumed by `extract-files.sh`; this tree extracts `lib/libsec-ril.so` for the RIL radio stack. |
| `extract-files.sh` | Extraction entry point: sources `tools/extract-utils/extract_utils.sh`, accepts an optional expanded-ROM path or defaults to `adb`, runs `extract` for this tree's blob lists, then chains to `vendor/samsung/millet3g-common/extract-files.sh` and finally `setup-makefiles.sh`. |
| `setup-makefiles.sh` | Makefile-generation entry point: same helper and chaining, calls `write_makefiles` for each `device-proprietary-files*.txt`. |
| `overlay/` | Resource overlays: enables the cellular radio access families (`config_radio_access_family` = `CDMA\|EVDO\|GSM\|WCDMA`) and customizes SystemUI quick-settings tiles including the `cell` mobile-network tile. |
| `docs/`, `scripts/` | Project documentation and the `check-docs.sh` consistency checker. |

## Build flow

1. The build system selects the product through `AndroidProducts.mk` (`millet3g`).
2. `evolution_millet3g.mk` pulls in the telephony-capable common configuration (`common_full_phone.mk`) and `full_millet3g.mk`.
3. `BoardConfig.mk` supplies kernel defconfig names (`millet3g_defconfig`, `millet3g_recovery_defconfig`), the radio/RIL include, the HIDL manifest, and vendor board configuration produced earlier by `setup-makefiles.sh`.
4. `device.mk` assembles packages, overlays, permissions, and inherits the vendor makefiles that list the proprietary blobs.
5. The kernel itself is built from `android_kernel_samsung_millet3g` through `AndroidKernel.mk`, which also appends the per-SKU DTBs to `zImage`.

## Boundaries

- This repository contains no kernel source, no DTS files, and no binary blobs.
- Common board configuration shared with other millet-family devices lives in `android_device_samsung_millet3g-common`.
- Proprietary binaries and their makefiles are generated into `vendor/samsung/millet3g*` and are not committed here.

---

<a id="arabic"></a>

<div dir="rtl" lang="ar">

## العربية

## الغرض

تصف هذه الوثيقة كيفية مشاركة ملفات هذا المستودع في بناء Android للجهاز `millet3g`. وهي تغطي فقط ما هو موجود في هذا المستودع؛ ف النواة ومستودع المورد موثّقة في مستودعيهما الخاصين.

## مكوّنات المستودع

| المسار | الدور |
| ------ | ----- |
| `AndroidProducts.mk` | يسجّل خيارات lunch وهي `evolution_millet3g-user` و`-userdebug` و`-eng` عبر `COMMON_LUNCH_CHOICES`. |
| `BoardConfig.mk` | تهيئة على مستوى اللوحة: يتضمّن `device/samsung/millet3g-common/BoardConfigCommon.mk`، ويضبط `TARGET_OTA_ASSERT_DEVICE` على `millet,millet3g`، ويختار defconfigَي `millet3g*` للنواة، ويصرّح عن `manifest.xml` عبر `DEVICE_MANIFEST_FILE`، ويتضمّن `$(COMMON_PATH)/radio/single/board.mk` لتهيئة راديو RIL، ويرث `vendor/samsung/millet3g/BoardConfigVendor.mk`. |
| `device.mk` | محتويات المنتج: يضيف `android.hardware.vibrator@1.0-impl`، ومسار تراكب الجهاز، ونطاق Soong، ويرث `vendor/samsung/millet3g/millet3g-vendor.mk` و`device/samsung/millet3g-common/millet.mk`. |
| `evolution_millet3g.mk` | تعريف منتج Evolution X (Android 11): يرث `full_millet3g.mk`، ويضبط `PRODUCT_DEVICE := millet3g` و`PRODUCT_NAME := evolution_millet3g` و`PRODUCT_GMS_CLIENTID_BASE := android-samsung`. |
| `full_millet3g.mk` | تعريف المنتج الكامل: يرث `full_base_telephony.mk` و`device.mk`، ويضبط `PRODUCT_NAME := full_millet3g` و`PRODUCT_DEVICE := millet3g` و`PRODUCT_MODEL := SM-T331`. |
| `manifest.xml` | بيان HIDL يصرّح عن `android.hardware.vibrator` بالإصدار 1.0 والواجهة `IVibrator` والنسخة `default` وناقل `passthrough`. يُشار إليه من `BoardConfig.mk` عبر `DEVICE_MANIFEST_FILE`. |
| `device-proprietary-files.txt` | قائمة blobs يستهلكها `extract-files.sh`؛ تستخرج هذه الشجرة `lib/libsec-ril.so` لمكدس راديو RIL. |
| `extract-files.sh` | نقطة الاستخراج: تستدعي `tools/extract-utils/extract_utils.sh`، وتقبل مسار ROM مفكوكًا اختياريًا أو تعتمد `adb`، وتشغّل `extract` لقوائم blobs هذه الشجرة، ثم تتصل بـ `vendor/samsung/millet3g-common/extract-files.sh` وأخيرًا `setup-makefiles.sh`. |
| `setup-makefiles.sh` | نقطة توليد ملفات makefiles: نفس الأداة المساعدة ونفس التسلسل، ويستدعي `write_makefiles` لكل ملف `device-proprietary-files*.txt`. |
| `overlay/` | تراكبات الموارد: تفعّل عائلات الوصول الراديوي الخلوي (`config_radio_access_family` = `CDMA\|EVDO\|GSM\|WCDMA`) وتخصّص بلاطات الإعدادات السريعة في SystemUI متضمنة بلاطة الشبكة `cell`. |
| `docs/`, `scripts/` | وثائق المشروع وفاحص الاتساق `check-docs.sh`. |

## تدفق البناء

1. يختار نظام البناء المنتج عبر `AndroidProducts.mk` (`millet3g`).
2. يسحب `evolution_millet3g.mk` تهيئة الهاتف المشتركة الداعمة للاتصال (`common_full_phone.mk`) و`full_millet3g.mk`.
3. يوفّر `BoardConfig.mk` أسماء defconfig للنواة (`millet3g_defconfig` و`millet3g_recovery_defconfig`)، وتضمين radio/RIL، وملف HIDL، وتهيئة بورد المورد المولّدة سابقًا عبر `setup-makefiles.sh`.
4. يجمع `device.mk` الحزم والتراكبات والأذونات ويرث ملفات makefiles الخاصة بالمورد التي تسرد الملفات الثنائية المملوكة.
5. تُبنى النواة نفسها من `android_kernel_samsung_millet3g` عبر `AndroidKernel.mk` الذي يلحق أيضًا ملفات DTB لكل SKU إلى `zImage`.

## الحدود

- لا يحتوي هذا المستودع على شيفرة نواة ولا ملفات DTS ولا ملفات ثنائية.
- التهيئة المشتركة للوحة بين أجهزة عائلة millet توجد في `android_device_samsung_millet3g-common`.
- الثنائيات المملوكة وملفات makefiles الخاصة بها تُولَّد في `vendor/samsung/millet3g*` ولا تُودَع هنا.

</div>
