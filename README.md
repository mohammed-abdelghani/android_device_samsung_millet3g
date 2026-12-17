<!-- SPDX-License-Identifier: Apache-2.0 -->

# android_device_samsung_millet3g

<a id="english"></a>
## English

Device tree for the Samsung Galaxy Tab 4 8.0 3G (millet3g) running Android.

[العربية](#arabic)

[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

## Overview

This repository is the Android device tree for the Samsung Galaxy Tab 4 8.0 3G, internally named `millet3g` (model SM-T331, Qualcomm Snapdragon 400 / MSM8226). It provides the BoardConfig, product makefiles, device overlays, and the vibrator HIDL manifest required to build the `evolution_millet3g` target (Evolution X (Android 11) port) inside a synced Android source tree.

Unlike the Wi-Fi-only `milletwifi` sibling, this variant is telephony-capable: the product inherits `full_base_telephony.mk` / `common_full_phone.mk`, the overlay enables the cellular radio access families, `device.mk` pulls in the RIL radio configuration, and `libsec-ril.so` is extracted as a device blob. All proprietary blobs are expected to come from the companion `android_device_samsung_millet3g-common` and `android_vendor_samsung_millet3g` repositories rather than this repository.

## Status and verification scope

- Verified in this repository: file contents, script syntax (`bash -n`), and the failure mode of the helper scripts when run outside an Android source tree (`./setup-makefiles.sh` exits 1 with "Unable to find helper script").
- Not verified: a full image build (requires a complete Android source tree plus extracted vendor blobs) and any on-device boot or functionality test. No hardware was attached or modified during documentation. Proprietary blobs have not been extracted yet — SM-T331 stock firmware is required for `extract-files.sh`.

## Features

- Telephony-capable tablet product configuration (GSM/WCDMA radio; `config_radio_access_family` = `CDMA|EVDO|GSM|WCDMA`).
- RIL support via `radio/single/board.mk` (`rild.libpath=/vendor/lib/libsec-ril.so`) and the `libsec-ril.so` blob entry.
- Vibrator HAL declared through the `android.hardware.vibrator@1.0` passthrough manifest (millet3g has no IR blaster).
- SystemUI quick-settings tile configuration including the `cell` (mobile network) tile.
- Delegation of blob extraction and common board configuration to `millet3g-common` and the vendor repository.

See [docs/01-architecture.md](docs/01-architecture.md) for the build-time role of each file.

## Architecture

```mermaid
flowchart LR
    BL["Bootloader (device stock)"] --> BB["boot / vendor_boot<br/>+ dtbo (if used)"]
    BB --> K["Kernel (zImage-dtb)<br/>millet3g"]
    K --> DTB["DTB per SKU<br/>(kernel repo)"]
    K --> AU["Android userspace<br/>(this repo + common tree)"]
    K --> VB["Vendor blobs<br/>+ RIL (libsec-ril)"]
```

This repository sits in the device-tree layer of the build: it describes the product (`millet3g`) and contributes makefiles, overlays, and the HIDL manifest. The kernel and its device-tree blobs live in `android_kernel_samsung_millet3g`; proprietary binaries live in the vendor repositories produced by `extract-files.sh`.

## Devices

| Device (codename / model)      | SoC                  | Architecture | DTS file (kernel repo)                                  | defconfig (kernel repo)                    | UART / console            | Storage      | Build verified | Runtime verified | Hardware status        |
| ------------------------------ | -------------------- | ------------ | ------------------------------------------------------- | ------------------------------------------ | ------------------------- | ------------ | -------------- | ---------------- | ---------------------- |
| millet3g / SM-T331 (Tab 4 8.0 3G) | Qualcomm Snapdragon 400 (MSM8226) | ARM          | `arch/arm/boot/dts/msm8226/msm8226-sec-millet3geur-r02.dts` (SKU variants r02–r06) | `arch/arm/configs/millet3g_defconfig` | Not documented in this repository | eMMC (per device spec; not re-verified) | No — full tree not available | No — no emulator target | Not tested on hardware |

## Getting started

Prerequisites: a synced Android source tree, this repository at `device/samsung/millet3g`, the companion tree at `device/samsung/millet3g-common`, and the vendor repositories at `vendor/samsung/millet3g*` produced by blob extraction.

The repository provides two scripts that are meant to run from inside the source tree:

```bash
# From device/samsung/millet3g inside the Android tree:
./extract-files.sh            # pulls blobs from a connected device via adb, or pass an expanded ROM path
./setup-makefiles.sh          # regenerates vendor makefiles without extracting blobs
```

Both scripts require `tools/extract-utils/extract_utils.sh` from the Android tree; run outside the tree they exit with status 1 and the message `Unable to find helper script`. For millet3g the blobs must come from SM-T331 stock firmware (build `T331XXS1BSA2` or newer); some pinned blob hashes may need updating to match the actual firmware revision. The full image build itself was not executed in this repository; the standard Android build flow is described in the [Android source build documentation](https://source.android.com/docs/setup/build/building).

## Repository layout

```
android_device_samsung_millet3g/
├── AndroidProducts.mk        # lunch target choices (evolution_millet3g-user/-userdebug/-eng)
├── BoardConfig.mk            # kernel config names, OTA assert devices, radio/RIL include
├── device.mk                 # product packages, overlays, vendor inherit
├── evolution_millet3g.mk     # Android product definition (PRODUCT_NAME/DEVICE)
├── millet3g.mk            # generic product definition (PRODUCT_NAME millet3g)
├── full_millet3g.mk          # full product definition (PRODUCT_MODEL SM-T331)
├── manifest.xml              # HIDL manifest: android.hardware.vibrator 1.0
├── device-proprietary-files.txt  # blob list for this tree (libsec-ril.so)
├── extract-files.sh          # blob extraction entry point (chains to millet3g-common)
├── setup-makefiles.sh        # vendor makefile generation entry point
├── overlay/                  # resource overlays (radio access families, SystemUI tiles)
├── docs/                     # project documentation
└── scripts/                  # repository tooling (check-docs.sh)
```

## Customizing the device configuration

To change board-level settings, edit `BoardConfig.mk` (kernel defconfig names, OTA assert list, radio include) and the product makefiles (`evolution_millet3g.mk`, `full_millet3g.mk`, `device.mk`). Resource-level changes belong in `overlay/`. See [docs/06-device-tree-and-config-reference.md](docs/06-device-tree-and-config-reference.md) for a field-by-field reference.

## Known limitations

- No proprietary blobs are stored in this repository; a build requires SM-T331 stock firmware and the vendor repositories generated by `extract-files.sh`.
- The device was not boot-tested on hardware and has no emulator target; camera, audio, GPU, and RIL functionality is unverified in this tree.
- Upstream LineageOS reports the millet3g SIM/telephony path as problematic on some builds; RIL may need additional work after blob extraction.
- The Android security patch level delivered by this tree was not verified.

## Safety and disclaimer

Unlocking the bootloader, flashing images, or running `extract-files.sh` against a real device can wipe user data, trip AVB (Android Verified Boot) verification, and permanently damage the device (hard brick). The commands that touch physical hardware were not executed during documentation. Proceed only with verified factory images and at your own risk; no warranty is provided.

## Documentation index

| Document | Description |
| -------- | ----------- |
| [docs/01-architecture.md](docs/01-architecture.md) | Role of each repository component in the Android build |
| [docs/03-building.md](docs/03-building.md) | Source-tree placement, blob extraction, and build entry points |
| [docs/06-device-tree-and-config-reference.md](docs/06-device-tree-and-config-reference.md) | Reference for BoardConfig, product makefiles, overlays, and manifest |
| [docs/09-hardware-bring-up.md](docs/09-hardware-bring-up.md) | Unexecuted checklist for verifying the device on real hardware |
| [CONTRIBUTING.md](CONTRIBUTING.md) | How to contribute changes and submit patches |
| [SECURITY.md](SECURITY.md) | How to report security issues |
| [NOTICE](NOTICE) | Copyright and attribution notices |

## Contributing and security reporting

Contributions are submitted as pull requests to the GitHub repository (`github.com/mohammed-abdelghani/android_device_samsung_millet3g`). See [CONTRIBUTING.md](CONTRIBUTING.md) for the change guidelines and [SECURITY.md](SECURITY.md) for the vulnerability reporting process.

## License

The code in this repository is licensed under the Apache License 2.0; see [LICENSE](LICENSE). Proprietary blobs are not part of this repository and are governed by their own terms in the vendor repositories. Kernel components built from `android_kernel_samsung_millet3g` carry GPL-2.0 licensing obligations when distributed; this documentation makes no legal claims and has not been reviewed by counsel.

## Credits

Android project and the CyanogenMod/AOSP heritage noted in file headers; Samsung for the device hardware.

---

<a id="arabic"></a>

<div dir="rtl" lang="ar">

## العربية

شجرة أجهزة (Device Tree) لـ Samsung Galaxy Tab 4 8.0 3G (‏`millet3g`‏) تعمل بنظام Android.

[English](#english)

## نظرة عامة

هذا المستودع هو شجرة أجهزة Android (أندرويد 11) للجهاز Samsung Galaxy Tab 4 8.0 3G، واسمه الداخلي `millet3g` (الطراز SM-T331، بمعالج Qualcomm Snapdragon 400 / MSM8226). ويوفّر ملف BoardConfig وملفات makefiles الخاصة بالمنتج وطبقات التراكب (overlays) وملف HIDL الخاص بالاهتزاز (vibrator)، وكلها مطلوبة لبناء هدف `evolution_millet3g` (Evolution X (Android 11)) داخل شجرة مصدر Android متزامَنة (synced).

على عكس شقيقته `milletwifi` (Wi-Fi فقط)، هذه النسخة تدعم الاتصال الهاتفي: المنتج يرث `full_base_telephony.mk` / `common_full_phone.mk`، والتراكب يفعّل عائلات الراديو الخلوية، و`device.mk` يضمّن تهيئة RIL، ويتم استخراج `libsec-ril.so` كملف ثنائي خاص بالجهاز. ومن المتوقّع أن تأتي جميع الملفات الثنائية المملوكة من المستودعين المرافقين `android_device_samsung_millet3g-common` و`android_vendor_samsung_millet3g` وليس من هذا المستودع.

## حالة المشروع ونطاق التحقق

- تم التحقق في هذا المستودع: محتويات الملفات، وسلامة بناء السكربتات (`bash -n`)، وسلوك فشل السكربتات المساعدة عند تشغيلها خارج شجرة مصدر Android (يخرج `./setup-makefiles.sh` بالرمز 1 مع الرسالة "Unable to find helper script").
- لم يتم التحقق من: بناء صورة كاملة (يتطلب شجرة مصدر Android كاملة بالإضافة إلى ملفات المورد المستخرجة)، وأي اختبار إقلاع أو تشغيل على جهاز فعلي. لم يُوصَل أي عتاد ولم يُعدَّل أثناء كتابة الوثائق. لم تُستخرج الملفات الثنائية بعد — يلزم firmware ستوك لـ SM-T331 لتشغيل `extract-files.sh`.

## المزايا

- تهيئة منتج لوحي بدعم الاتصال الهاتفي (‏GSM/WCDMA؛ `config_radio_access_family` = `CDMA|EVDO|GSM|WCDMA`).
- دعم RIL عبر `radio/single/board.mk` (‏`rild.libpath=/vendor/lib/libsec-ril.so`) وإدخال blob لـ `libsec-ril.so`.
- إعلان خدمة الهزاز (vibrator) عبر manifest بنمط HIDL passthrough — ‏millet3g ليس فيه ناقل IR.
- تهيئة بلاطات الإعدادات السريعة في SystemUI متضمنة بلاطة الشبكة الخلوية `cell`.
- تفويض استخراج الملفات الثنائية وتهيئة اللوحة المشتركة إلى `millet3g-common` ومستودع المورد.

راجع [docs/01-architecture.md](docs/01-architecture.md) لدور كل ملف في وقت البناء.

## المعمارية

```
+------------------+     +---------------------+     +----------------------+
||  Bootloader      | --> |  boot / vendor_boot | --> |  Kernel (zImage-dtb) |
||  (device stock)  |     |  + dtbo (if used)   |     |  millet3g  |
+------------------+     +---------------------+     +----------+-----------+
                                                                |
                          +-------------------------------------+-------------------------------------+
                          |                                     |                                     |
                  +-------v--------+                    +-------v--------+                    +-------v--------+
                  |  DTB per SKU   |                    | Android        |                    | Vendor blobs   |
                  |  (kernel repo) |                    | userspace      |                    | + RIL          |
                  +----------------+                    | (this repo +   |                    | (libsec-ril)   |
                                                        |  common tree)  |                    +----------------+
                                                        +----------------+
```

يقع هذا المستودع في طبقة شجرة الأجهزة من عملية البناء: فهو يصف المنتج (`millet3g`) ويساهم بملفات makefiles وطبقات التراكب وملف HIDL. أما النواة وملفات شجرة الأجهزة الثنائية (DTB) فتقع في `android_kernel_samsung_millet3g`، والثنائيات المملوكة في مستودعات المورد الناتجة عن `extract-files.sh`.

## الأجهزة

| الجهاز (الاسم الرمزي / الطراز) | المعالج | المعمارية | ملف DTS (مستودع النواة) | defconfig (مستودع النواة) | UART / وحدة التحكم | التخزين | التحقق من البناء | التحقق من التشغيل | حالة العتاد الفعلي |
| ------------------------------ | ------ | --------- | ---------------------- | ------------------------ | ------------------ | ------- | ---------------- | ----------------- | ----------------- |
| millet3g / SM-T331 (‏Tab 4 8.0 3G) | Qualcomm Snapdragon 400 (MSM8226) | ARM | `arch/arm/boot/dts/msm8226/msm8226-sec-millet3geur-r02.dts` (‏متغيرات SKU‏ من r02 إلى r06) | `arch/arm/configs/millet3g_defconfig` | غير موثّق في هذا المستودع | eMMC (‏وفق مواصفات الجهاز؛ لم يُعَد التحقق) | لا — الشجرة الكاملة غير متوفرة | لا — لا يوجد هدف محاكاة | لم يُختبر على عتاد فعلي |

## البدء السريع

المتطلبات: شجرة مصدر Android متزامَنة، هذا المستودع في المسار `device/samsung/millet3g`، والشجرة المشتركة في `device/samsung/millet3g-common`، ومستودعات المورد في `vendor/samsung/millet3g*` الناتجة عن استخراج الملفات الثنائية.

يوفّر المستودع سكربتين يُفترض تشغيلهما من داخل شجرة المصدر:

```bash
# من داخل device/samsung/millet3g في شجرة Android:
./extract-files.sh            # يسحب الملفات الثنائية من جهاز متصل عبر adb، أو مرّر مسار ROM مفكوك الضغط
./setup-makefiles.sh          # يعيد توليد ملفات makefiles الخاصة بالمورد دون استخراج
```

كلا السكربتين يتطلبان `tools/extract-utils/extract_utils.sh` من شجرة Android؛ وعند تشغيلهما خارج الشجرة يخرجان بالرمز 1 والرسالة `Unable to find helper script`. بالنسبة لـ millet3g يجب أن تأتي الـ blobs من firmware ستوك لـ SM-T331 (‏الإصدار `T331XXS1BSA2` أو أحدث)؛ وقد تحتاج بعض بصمات الـ blobs المثبَّتة (pinned) إلى تحديث لتطابق إصدار الـ firmware الفعلي. لم يُنفَّذ بناء الصورة الكاملة في هذا المستودع؛ وتوجد وصفة بناء أندرويد القياسية في [وثائق بناء مصدر أندرويد](https://source.android.com/docs/setup/build/building).

## هيكل المستودع

```
android_device_samsung_millet3g/
├── AndroidProducts.mk        # خيارات هدف lunch (‏evolution_millet3g-user/-userdebug/-eng)
├── BoardConfig.mk            # أسماء defconfig للنواة، أجهزة OTA، تضمين radio/RIL
├── device.mk                 # حزم المنتج، التراكبات، وراثة المورد
├── evolution_millet3g.mk     # تعريف منتج Android (‏PRODUCT_NAME/DEVICE)
├── millet3g.mk            # تعريف منتج عام (‏PRODUCT_NAME‏ millet3g)
├── full_millet3g.mk          # تعريف المنتج الكامل (‏PRODUCT_MODEL SM-T331)
├── manifest.xml              # بيان HIDL: ‏android.hardware.vibrator 1.0
├── device-proprietary-files.txt  # قائمة blobs لهذا الشجرة (‏libsec-ril.so)
├── extract-files.sh          # نقطة استخراج الملفات الثنائية (تتصل بـ millet3g-common)
├── setup-makefiles.sh        # نقطة توليد ملفات makefiles للمورد
├── overlay/                  # تراكبات الموارد (‏عائلات الوصول الراديوي، بلاطات SystemUI)
├── docs/                     # وثائق المشروع
└── scripts/                  # أدوات المستودع (‏check-docs.sh)
```

## تخصيص تهيئة الجهاز

لتغيير إعدادات اللوحة، عدّل `BoardConfig.mk` (أسماء defconfig للنواة، قائمة أجهزة OTA، تضمين radio) وملفات تعريف المنتج (`evolution_millet3g.mk`، `full_millet3g.mk`، `device.mk`). وتخصيصات الموارد تكون في `overlay/`. راجع [docs/06-device-tree-and-config-reference.md](docs/06-device-tree-and-config-reference.md) لمرجع تفصيلي لكل حقل.

## القيود المعروفة

- لا تحتوي هذه الشجرة على ملفات ثنائية مملوكة؛ فالبناء يتطلب firmware ستوك لـ SM-T331 ومستودعات المورد المولّدة عبر `extract-files.sh`.
- لم يُختبر الجهاز على عتاد فعلي وليس له هدف محاكاة؛ وظائف الكاميرا والصوت ومعالج الرسوم وRIL غير متحققة في هذه الشجرة.
- يُبلغ LineageOS upstream عن مشاكل في مسار SIM/الهاتف على millet3g في بعض البناءات؛ قد يحتاج RIL إلى عمل إضافي بعد استخراج الـ blobs.
- مستوى تصحيح أمان أندرويد (security patch level) الذي توفّره هذه الشجرة لم يتم التحقق منه.

## السلامة وإخلاء المسؤولية

فتح مُحمِّل الإقلاع (bootloader unlock) وفلاش الصور وتشغيل `extract-files.sh` على جهاز فعلي قد يمحو بيانات المستخدم، ويتجاوز تحقق AVB (Android Verified Boot)، ويتلف الجهاز بشكل دائم (تعطّل كلي). لم تُنفَّذ الأوامر التي تمس عتادًا فعليًا أثناء كتابة الوثائق. تابع فقط مع صور مصنع موثّقة وعلى مسؤوليتك الخاصة؛ ولا يوجد أي ضمان.

## فهرس الوثائق

| الوثيقة | الوصف |
| ------- | ----- |
| [docs/01-architecture.md](docs/01-architecture.md) | دور كل مكوّن في المستودع أثناء بناء Android |
| [docs/03-building.md](docs/03-building.md) | مواضع شجرة المصدر، واستخراج الملفات الثنائية، ونقاط البناء |
| [docs/06-device-tree-and-config-reference.md](docs/06-device-tree-and-config-reference.md) | مرجع BoardConfig وملفات تعريف المنتج والتراكبات والـ manifest |
| [docs/09-hardware-bring-up.md](docs/09-hardware-bring-up.md) | قائمة تحقق غير منفَّذة للتحقق من الجهاز على عتاد حقيقي |
| [CONTRIBUTING.md](CONTRIBUTING.md) | كيفية المساهمة وإرسال التصحيحات |
| [SECURITY.md](SECURITY.md) | كيفية الإبلاغ عن الثغرات الأمنية |
| [NOTICE](NOTICE) | إشعارات حقوق النشر والإسناد |

## المساهمة والإبلاغ الأمني

تُقدَّم المساهمات كطلبات سحب (pull requests) إلى مستودع GitHub (`github.com/mohammed-abdelghani/android_device_samsung_millet3g`). راجع [CONTRIBUTING.md](CONTRIBUTING.md) لإرشادات التغيير و[SECURITY.md](SECURITY.md) لعملية الإبلاغ عن الثغرات.

## الترخيص

الشيفرة في هذا المستودع مرخّصة بموجب رخصة Apache 2.0؛ راجع [LICENSE](LICENSE). الملفات الثنائية المملوكة ليست جزءًا من هذا المستودع وتخضع لشروطها الخاصة في مستودعات المورد. ومكوّنات النواة المبنية من `android_kernel_samsung_millet3g` تحمل التزامات ترخيص GPL-2.0 عند التوزيع؛ ولا تقدّم هذه الوثائق أي ادعاءات قانونية ولم تُراجَع من مستشار قانوني.

## الاعتمادات

مشروع Android ونسب CyanogenMod/AOSP المدوّن في رؤوس الملفات؛ وSamsung لعتاد الجهاز.

</div>
