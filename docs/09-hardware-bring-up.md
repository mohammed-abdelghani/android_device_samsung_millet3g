<!-- SPDX-License-Identifier: Apache-2.0 -->

# Hardware bring-up — android_device_samsung_millet3g

<a id="english"></a>
## English

This checklist covers the verification steps that could not be executed during documentation because no physical device was attached. Every command below is **not executed**; run them only on a device you are prepared to wipe.

## Preconditions

- Unlocked bootloader on the target `millet3g` device (unlocking wipes userdata).
- A bootable image set built from a synced Evolution X tree with the vendor blobs extracted.
- `adb` and `fastboot` binaries from the Android SDK platform-tools.

## Flashing (not executed)

```bash
fastboot flash boot boot.img
fastboot flash system system.img
fastboot flash vendor vendor.img
fastboot -w reboot        # wipes userdata; required on first flash
```

Expected result: device boots into the Evolution X setup wizard. AVB may reject unsigned images; the expected failure mode is a reboot loop or a verification error on the bootloader screen.

## Serial console (not executed)

If a UART adapter is attached to the tablet's service points, the kernel command line in the device tree (`chosen`/`bootargs` in the kernel repository DTS) determines the console device. Capture the boot log from power-on to `init` start and check for:

- kernel version banner matching Linux 3.4.x,
- successful mount of `/system`, `/vendor`, and `/data`,
- SELinux status line (`SELinux: permissive` or `enforcing`).

## Functional spot checks (not executed)

| Area | Check | Expected result |
| ---- | ----- | --------------- |
| Wi-Fi | Settings → Wi-Fi → join a network | Connection and internet access |
| Bluetooth | Pair a peripheral | Successful pairing |
| Display | Default resolution and rotation | 800x1280 panel, auto-rotation |
| Touch | Edge and center touch input | Responsive input without dead zones |
| Cellular (3G) | Insert a SIM, check signal and mobile-data toggle | `ServiceState` shows service; `adb shell dumpsys telephony.registry` reports data connection |
| SMS/voice | Send/receive SMS, place a test call | Messaging and dialer work end-to-end through RIL |
| Vibrator | Trigger haptic feedback in settings | Device vibrates; `dumpsys vibrator` shows the HAL |
| Audio | Media playback and call audio path | Audible output through speakers; earpiece during calls |
| Camera | Photo and video capture | Working front and rear cameras |
| Storage | `adb shell df -h /data` | `/data` mounted with expected capacity |

## Regression checks after changes

- `adb shell getprop ro.build.fingerprint` should report a `evolution_millet3g` build.
- `adb shell getenforce` should report `Enforcing` unless permissive mode was intentionally set.
- `adb shell getprop init.svc.rild` should report `running`; `adb shell lshal` should list `android.hardware.radio@1.1` and `android.hardware.vibrator@1.0`.

---

<a id="arabic"></a>

<div dir="rtl" lang="ar">

## العربية

تغطي قائمة التحقق هذه الخطوات التي تعذّر تنفيذها أثناء كتابة الوثائق لعدم توصيل أي جهاز فعلي. كل أمر أدناه **غير منفَّذ**؛ شغّله فقط على جهاز مستعد لمسح بياناته.

## المتطلبات المسبقة

- مُحمِّل إقلاع مفتوح (unlocked) على جهاز `millet3g` المستهدف (فتح المُحمِّل يمحو بيانات المستخدم).
- مجموعة صور قابلة للإقلاع مبنية من شجرة Evolution X متزامَنة مع استخراج ملفات المورد.
- أداتا `adb` و`fastboot` من حزمة Android SDK platform-tools.

## الفلاش (غير منفَّذ)

```bash
fastboot flash boot boot.img
fastboot flash system system.img
fastboot flash vendor vendor.img
fastboot -w reboot        # يمسح بيانات المستخدم؛ مطلوب عند أول فلاش
```

النتيجة المتوقعة: يقلع الجهاز إلى معالج إعداد Evolution X. قد يرفض AVB الصور غير الموقعة؛ ونمط الفشل المتوقع هو حلقة إعادة إقلاع أو خطأ تحقق في شاشة المُحمِّل.

## وحدة التحكم التسلسلية (غير منفَّذة)

إذا وُصِلت محوّل UART بنقاط الخدمة في الجهاز اللوحي، فإن سطر أوامر النواة في شجرة الأجهزة (`chosen`/`bootargs` في ملفات DTS بمستودع النواة) يحدد جهاز وحدة التحكم. التقط سجل الإقلاع من لحظة التشغيل حتى بدء `init` وتحقق من:

- لافتة إصدار النواة تطابق Linux 3.4.x،
- نجاح تركيب `/system` و`/vendor` و`/data`،
- سطر حالة SELinux (`SELinux: permissive` أو `enforcing`).

## فحوصات وظيفية سريعة (غير منفَّذة)

| المجال | الفحص | النتيجة المتوقعة |
| ------ | ----- | ---------------- |
| Wi-Fi | الإعدادات ← Wi-Fi ← الاتصال بشبكة | اتصال ووصول إلى الإنترنت |
| Bluetooth | إقران جهاز ملحق | إقران ناجح |
| الشاشة | الدقة الافتراضية وتدوير الشاشة | لوحة 800x1280 وتدوير تلقائي |
| اللمس | إدخال اللمس في الأطراف والمركز | استجابة دون مناطق ميتة |
| خلوية (3G) | إدخال شريحة SIM والتحقق من الإشارة ومفتاح بيانات الجوال | تُظهر `ServiceState` خدمة؛ ويُظهر `adb shell dumpsys telephony.registry` اتصال بيانات |
| SMS/الصوت | إرسال/استقبال SMS وإجراء مكالمة تجريبية | تعمل المراسلة وواجهة الاتصال عبر RIL |
| الاهتزاز | تشغيل اللمس الاهتزازي (haptics) في الإعدادات | يهتز الجهاز؛ ويُظهر `dumpsys vibrator` خدمة HAL |
| الصوت | تشغيل وسائط ومسار صوت المكالمات | صوت مسموع عبر مكبرات الصوت؛ وسماعة الأذن أثناء المكالمات |
| الكاميرا | التقاط صور وفيديو | عمل الكاميرا الأمامية والخلفية |
| التخزين | `adb shell df -h /data` | تركيب `/data` بالسعة المتوقعة |

## فحوصات انحدار بعد التغييرات

- يجب أن يُظهر `adb shell getprop ro.build.fingerprint` بناءً باسم `evolution_millet3g`.
- يجب أن يُظهر `adb shell getenforce` القيمة `Enforcing` ما لم يُفعَّل الوضع المتساهل عمدًا.
- يجب أن يُظهر `adb shell getprop init.svc.rild` القيمة `running`؛ ويجب أن تُدرج `adb shell lshal` خدمتي `android.hardware.radio@1.1` و`android.hardware.vibrator@1.0`.

</div>
