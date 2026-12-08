<!-- SPDX-License-Identifier: GPL-2.0-only -->

# Licensing — android_kernel_samsung_milletwifi

<a id="english"></a>
## English

## License classification

| Component | License | Source of evidence |
| --------- | ------- | ------------------ |
| Kernel core and most drivers | GPL-2.0 (kernel `COPYING`) | `COPYING` file; file headers |
| Device-tree sources (`arch/arm/boot/dts/`) | GPL-2.0 | DTS file headers ("GNU General Public License version 2") |
| `init`-adjacent or helper code | Per-file headers; most are GPL-2.0 | File headers |
| Upstream `Documentation/` | GPL-2.0 (kernel documentation convention) | Upstream content, unmodified |

## Redistribution notes

- The kernel is GPL-2.0. Distributing kernel binaries (zImage, DTBs, modules) requires offering the corresponding source under GPL-2.0 terms; building from this repository satisfies that for the kernel itself.
- Android userspace and vendor blobs are separate works with their own licenses; they are not part of this repository.
- No license text in this repository has been modified; `COPYING` is the unmodified GPL-2.0 text.

## What this documentation does not claim

This document describes licenses as found in file headers and license texts. It is not legal advice and has not been reviewed by counsel.

---

<a id="arabic"></a>

<div dir="rtl" lang="ar">

## العربية

## تصنيف التراخيص

| المكوّن | الترخيص | مصدر الدليل |
| ------- | ------- | ----------- |
| نواة النظام ومعظم المشغّلات | GPL-2.0 (‏`COPYING` النواة) | ملف `COPYING`؛ ورؤوس الملفات |
| مصادر شجرة الأجهزة (`arch/arm/boot/dts/`) | GPL-2.0 | ترويسات ملفات DTS (‏"GNU General Public License version 2") |
| الشيفرة المساعدة المجاورة لـ init | حسب ترويسات كل ملف؛ معظمها GPL-2.0 | رؤوس الملفات |
| `Documentation/` المنبع | GPL-2.0 (‏اصطلاح توثيق النواة) | محتوى منبع غير معدّل |

## ملاحظات إعادة التوزيع

- النواة مرخّصة بـ GPL-2.0. توزيع ثنائيات النواة (‏zImage، ملفات DTB، الوحدات) يتطلب توفير المصدر المقابل بشروط GPL-2.0؛ والبناء من هذا المستودع يحقق ذلك للنواة نفسها.
- مساحة مستخدم أندرويد وملفات blobs المملوكة أعمال منفصلة بتراخيصها الخاصة؛ وهي ليست جزءًا من هذا المستودع.
- لم يُعدَّل أي نص ترخيص في هذا المستودع؛ و`COPYING` هو نص GPL-2.0 غير المعدّل.

## ما لا تدّعيه هذه الوثيقة

تصف هذه الوثيقة التراخيص كما وجدت في ترويسات الملفات ونصوص التراخيص. وهي ليست استشارة قانونية ولم تُراجَع من مستشار قانوني.

</div>
