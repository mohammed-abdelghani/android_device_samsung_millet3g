<!-- SPDX-License-Identifier: Apache-2.0 -->

# Security Policy — android_device_samsung_millet3g

<a id="english"></a>
## English

## Reporting a vulnerability

Report suspected security issues privately through GitHub: open a security advisory on this repository, or contact the maintainer through the GitHub profile associated with the repository owner. Do not open public issues for unpatched vulnerabilities.

Include: affected files or components, reproduction steps, and potential impact. This device tree contains no cryptographic code of its own; issues in the kernel should be reported to the kernel repository maintainers, and issues in AOSP/Evolution X components to the upstream projects.

## Scope notes

- SELinux policy additions live in the companion `android_device_samsung_millet3g-common` tree (`sepolicy/`) and are in scope for policy-weakening reports.
- The device relies on AVB and the stock boot chain; verified-boot bypasses belong to the bootloader/firmware layer and are outside this repository.

---

<a id="arabic"></a>

<div dir="rtl" lang="ar">

## العربية

## الإبلاغ عن ثغرة أمنية

أبلغ عن الثغرات الأمنية المشتبه بها بشكل خاص عبر GitHub: افتح إشعارًا أمنيًا (security advisory) على هذا المستودع، أو تواصل مع المشرف عبر حساب GitHub المرتبط بمالك المستودع. لا تفتح مشاكل عامة للثغرات غير المُصلَحة.

أرفق: الملفات أو المكونات المتأثرة، وخطوات إعادة الإنتاج، والأثر المحتمل. لا تحتوي شجرة الأجهزة هذه على شيفرة تشفيرية خاصة بها؛ فمشاكل النواة تُبلَّغ لمشرفي مستودع النواة، ومشاكل مكونات AOSP/Evolution X للمشاريع المنبع.

## ملاحظات النطاق

- إضافات سياسة SELinux موجودة في شجرة `android_device_samsung_millet3g-common` المرافقة (`sepolicy/`) وهي مشمولة في بلاغات إضعاف السياسة.
- يعتمد الجهاز على AVB وسلسلة الإقلاع الأصلية؛ فتجاوزات التحقق من الإقلاع تتبع طبقة المُحمِّل/البرنامج الثابت وهي خارج هذا المستودع.

</div>
