<!-- SPDX-License-Identifier: Apache-2.0 -->

# Contributing — android_device_samsung_millet3g

<a id="english"></a>
## English

## How to contribute

This repository is hosted on GitHub. Submit changes as pull requests against the `evox-10` branch (or `main` if that is the integration branch for your work).

## Change guidelines

- This tree is telephony-capable (SM-T331 3G): keep the radio/RIL wiring (`radio/single/board.mk`, overlay `config_radio_access_family`) consistent with the extracted blobs. Do not disable telephony without a documented device reason.
- Board-level settings belong in `BoardConfig.mk`; product contents in `device.mk` and the `evolution_millet3g.mk`/`full_millet3g.mk` pair; resources in `overlay/`.
- Do not commit generated vendor files or proprietary blobs; they are produced by `extract-files.sh`/`setup-makefiles.sh` under `vendor/`.
- Match the existing file-header license convention (Apache-2.0) on new files.
- Run `scripts/check-docs.sh` before submitting documentation changes.

## Commit style

Follow the existing history style: short imperative subjects such as `device: set PRODUCT_MODEL to SM-T331`.

---

<a id="arabic"></a>

<div dir="rtl" lang="ar">

## العربية

## كيفية المساهمة

هذا المستودع مستضاف على GitHub. قدّم التغييرات كطلبات سحب (pull requests) على فرع `evox-10` (أو `main` إن كان هو فرع الدمج في عملك).

## إرشادات التغيير

- هذه الشجرة تدعم الاتصال الهاتفي (‏SM-T331 3G): حافظ على اتساق تهيئة الراديو/RIL ‏(`radio/single/board.mk`، و`config_radio_access_family` في التراكب) مع ملفات الـ blobs المستخرجة. لا تعطّل الاتصال الهاتفي دون سبب جهاز موثّق.
- إعدادات اللوحة تكون في `BoardConfig.mk`؛ ومحتويات المنتج في `device.mk` وملفي `evolution_millet3g.mk`/`full_millet3g.mk`؛ والموارد في `overlay/`.
- لا تُودِع ملفات المورد المولّدة أو الملفات الثنائية المملوكة؛ فهي تُنتَج عبر `extract-files.sh`/`setup-makefiles.sh` تحت `vendor/`.
- اتبع اصطلاح رؤوس التراخيص القائم (Apache-2.0) في الملفات الجديدة.
- شغّل `scripts/check-docs.sh` قبل إرسال تغييرات الوثائق.

## أسلوب الالتزامات (commits)

اتبع نمط السجل الحالي: عناوين أمرية قصيرة مثل `device: set PRODUCT_MODEL to SM-T331`.

</div>
