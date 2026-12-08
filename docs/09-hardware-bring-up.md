<!-- SPDX-License-Identifier: GPL-2.0-only -->

# Hardware bring-up — android_kernel_samsung_milletwifi

<a id="english"></a>
## English

This checklist covers kernel-level verification steps that could not be executed during documentation because no physical device was attached and no ARM toolchain is installed on the documentation machine. Commands below are **not executed**; run them only on hardware you are prepared to wipe.

## Preconditions

- `milletwifi` device with unlocked bootloader.
- `boot.img` built from this kernel (normal or recovery defconfig) plus matching DTB.
- `adb`/`fastboot` from Android SDK platform-tools.

## Serial console (not executed)

Attach a UART adapter to the tablet's service points. The console device is determined by `chosen`/`stdout-path`/`bootargs` in the DTS (`arch/arm/boot/dts/msm8226/`). Capture from power-on and verify:

- Kernel version banner reports `Linux version 3.4.113`.
- No `Error: unrecognized/unsupported` DTB warnings for the milletwifi nodes.
- `Freeing unused kernel memory` appears (successful boot to init).

## Boot verification (not executed)

```bash
fastboot flash boot boot.img        # or the recovery image for recovery defconfig
fastboot reboot
adb shell uname -r                  # expect 3.4.113
adb shell cat /proc/version
adb shell cat /proc/device-tree/model 2>/dev/null || cat /proc/device-tree/compatible
```

Expected: device reaches the lock screen; `uname -r` reports the 3.4.113 kernel.

## Crash-log verification (not executed)

The defconfig enables `CONFIG_ANDROID_PERSISTENT_RAM` and `CONFIG_ANDROID_RAM_CONSOLE`. After inducing a controlled kernel fault (e.g., `echo c > /proc/sysrq-trigger` on a userdebug build), reboot and check:

```bash
adb shell ls /sys/fs/pstore/ 2>/dev/null
adb shell cat /proc/last_kmsg 2>/dev/null | tail -50
```

Expected: a console-ramoops or pstore record containing the panic trace.

## Module verification (not executed)

```bash
adb shell ls /vendor/lib/modules/ | head
adb shell cat /proc/modules | head
```

Expected: vendor modules load without `disagrees about version of symbol` errors (modules must be built from the same kernel source).

## DTB selection verification (not executed)

With six SKU revisions compiled in, confirm the bootloader picks the DTB matching the board revision by checking the kernel log for the detected `qcom,msm-id`/board-id values against the `r00`–`r05` model strings.

---

<a id="arabic"></a>

<div dir="rtl" lang="ar">

## العربية

تغطي قائمة التحقق هذه خطوات تحقق على مستوى النواة تعذّر تنفيذها أثناء كتابة الوثائق لعدم توصيل جهاز فعلي ولغياب سلسلة أدوات ARM على جهاز التوثيق. الأوامر أدناه **غير منفَّذة**؛ شغّلها فقط على عتاد مستعد لمسحه.

## المتطلبات المسبقة

- جهاز `milletwifi` بمُحمِّل إقلاع مفتوح.
- `boot.img` مبنية من هذه النواة (‏defconfig عادية أو استرداد) مع DTB مطابق.
- `adb`/`fastboot` من Android SDK platform-tools.

## وحدة التحكم التسلسلية (غير منفَّذة)

وصّل محوّل UART بنقاط الخدمة في الجهاز اللوحي. يحدد جهاز وحدة التحكم قيم `chosen`/`stdout-path`/`bootargs` في DTS (`arch/arm/boot/dts/msm8226/`). التقط السجل من لحظة التشغيل وتحقق من:

- لافتة إصدار النواة تُظهر `Linux version 3.4.113`.
- عدم وجود تحذيرات `Error: unrecognized/unsupported` لعقد milletwifi في DTB.
- ظهور `Freeing unused kernel memory` (‏إقلاع ناجح حتى init).

## التحقق من الإقلاع (غير منفَّذ)

```bash
fastboot flash boot boot.img        # أو صورة الاسترداد لـ defconfig الاسترداد
fastboot reboot
adb shell uname -r                  # المتوقع 3.4.113
adb shell cat /proc/version
adb shell cat /proc/device-tree/model 2>/dev/null || cat /proc/device-tree/compatible
```

المتوقع: يصل الجهاز إلى شاشة القفل؛ ويُظهر `uname -r` النواة 3.4.113.

## التحقق من سجلات الأعطال (غير منفَّذ)

يفعّل defconfig الخيارين `CONFIG_ANDROID_PERSISTENT_RAM` و`CONFIG_ANDROID_RAM_CONSOLE`. بعد استحداث عطل نواة مضبوط (مثل `echo c > /proc/sysrq-trigger` على بناء userdebug)، أعد التشغيل وتحقق:

```bash
adb shell ls /sys/fs/pstore/ 2>/dev/null
adb shell cat /proc/last_kmsg 2>/dev/null | tail -50
```

المتوقع: سجل console-ramoops أو pstore يحوي تتبع الـ panic.

## التحقق من الوحدات (غير منفَّذ)

```bash
adb shell ls /vendor/lib/modules/ | head
adb shell cat /proc/modules | head
```

المتوقع: تحميل وحدات المورد دون أخطاء `disagrees about version of symbol` (‏يجب أن تُبنى الوحدات من مصدر النواة نفسه).

## التحقق من اختيار DTB (غير منفَّذ)

مع ترجمة ستة إصدارات SKU، أكّد أن المُحمِّل يختار DTB المطابق لإصدار اللوحة عبر فحص قيم `qcom,msm-id`/board-id المكتشفة في سجل النواة مقابل سلاسل model في `r00`–`r05`.

</div>
