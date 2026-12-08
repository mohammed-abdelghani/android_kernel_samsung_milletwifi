<!-- SPDX-License-Identifier: GPL-2.0-only -->

# Architecture — android_kernel_samsung_milletwifi

<a id="english"></a>
## English

## Purpose

This document describes the structure of this kernel tree and how it is built for `milletwifi`. Upstream kernel documentation under `Documentation/` describes the generic kernel; this document covers only the project-specific parts.

## Tree structure

| Path | Role |
| ---- | ---- |
| `Makefile` | Top-level kernel makefile; `VERSION=3`, `PATCHLEVEL=4`, `SUBLEVEL=113`, `NAME=Saber-toothed Squirrel`. |
| `arch/arm/` | ARM architecture code; `mach-msm/` holds Qualcomm MSM machine support including `board-millet-gpiomux.c` (`CONFIG_SEC_MILLET_PROJECT`) for milletwifi pinmux. |
| `arch/arm/boot/dts/msm8226/` | Device-tree sources: `msm8226-sec-milletwifieur-r00` … `r05` (`.dts` + `.dtsi` pairs) plus shared MSM8226 includes. Models read `[MILLET-WIFI(-EUR-OPEN)] Rev-0X-MTP-v2`; root compatible is `qcom,apq8026-mtp`, `qcom,apq8026`, `qcom,mtp`. |
| `arch/arm/configs/` | Three milletwifi defconfigs plus the full upstream defconfig set. |
| `android/` | `configs/android-base.cfg` and `android-recommended.cfg` fragments and a README describing `scripts/kconfig/merge_config.sh` usage. |
| `AndroidKernel.mk` | Makefile glue used when the kernel is built inside an Android source tree (`make -C kernel O=...`). Handles defconfig fragments (`VARIANT_DEFCONFIG`, `DEBUG_DEFCONFIG`, `SELINUX_DEFCONFIG`, `SELINUX_LOG_DEFCONFIG`, `TIMA_DEFCONFIG`), modules install, headers install, and appends DTBs to `zImage`. |
| `build_kernel.sh` | Standalone build script: sets `ARCH=arm`, locates `arm-linux-androideabi-4.9` in the repo root or `CROSS_COMPILE`, builds `evolution_milletwifi_defconfig` into `output/`, then compiles `zImage` and DTBs. |
| `drivers/`, `kernel/`, `mm/`, `fs/`, `net/`, etc. | Upstream Linux 3.4 sources with Samsung/Qualcomm downstream modifications. |
| `COPYING` | GPL-2.0 license text. |
| `Documentation/` | Upstream kernel documentation — not project documentation. |

## Build flow

### Standalone (`build_kernel.sh`)

1. Resolve `CROSS_COMPILE` (repo-local `arm-linux-androideabi-4.9/` or PATH).
2. `make O=output evolution_milletwifi_defconfig`
3. `make -j$(nproc) O=output` → `output/arch/arm/boot/zImage` plus per-SKU `.dtb` files via the `dtbs`/append logic.

### Inside an Android tree (`AndroidKernel.mk`)

1. The device `BoardConfig.mk` sets `TARGET_KERNEL_CONFIG` (`evolution_milletwifi_defconfig`) and `TARGET_KERNEL_SOURCE := kernel`.
2. The Android build invokes `AndroidKernel.mk`, which configures `$(KERNEL_OUT)` with the defconfig and optional variant/debug/SELinux fragments, builds `vmlinux`, installs modules to `system/lib/modules`, installs headers, then runs `append-dtb`: for every `msm8226-sec-milletwifieur*.dts` it calls the freshly built `scripts/dtc/dtc` with `-p 1024` and concatenates `zImage + dtb` into per-SKU `zImage-dtb`-style outputs.

## Device-tree selection

All six `r00`–`r05` DTS files are compiled; the bootloader selects the matching DTB at boot (the append step produces one combined image per DTS). The `.dtsi` files hold per-revision deltas; the camera sensor include `msm8226-camera-sensor-mtp-millet_eur-r02.dtsi` exists for reference/MTP use.

## Boundaries

- Kernel modules are built in-tree; vendor modules come from the vendor repositories, not this tree.
- No GKI/KMI artifacts exist; the kernel–userspace interface is fixed per build.
- `Documentation/` is upstream content and is intentionally untouched.

---

<a id="arabic"></a>

<div dir="rtl" lang="ar">

## العربية

## الغرض

تصف هذه الوثيقة بنية شجرة النواة هذه وكيفية بنائها لـ `milletwifi`. توثّق `Documentation/` المنبع النواة بشكل عام؛ وهذه الوثيقة تغطي فقط الأجزاء الخاصة بالمشروع.

## بنية الشجرة

| المسار | الدور |
| ------ | ----- |
| `Makefile` | ملف_make الجذري للنواة؛ `VERSION=3` و`PATCHLEVEL=4` و`SUBLEVEL=113` و`NAME=Saber-toothed Squirrel`. |
| `arch/arm/` | شيفرة معمارية ARM؛ ويضم `mach-msm/` دعم آلات Qualcomm MSM بما فيه `board-millet-gpiomux.c` (`CONFIG_SEC_MILLET_PROJECT`) لتكوين أطراف milletwifi. |
| `arch/arm/boot/dts/msm8226/` | مصادر شجرة الأجهزة: `msm8226-sec-milletwifieur-r00` إلى `r05` (‏أزواج `.dts` + `.dtsi`) بالإضافة إلى ترويسات MSM8226 المشتركة. القوالب `model` تقرأ `[MILLET-WIFI(-EUR-OPEN)] Rev-0X-MTP-v2`؛ والجذر `compatible` هو `qcom,apq8026-mtp` و`qcom,apq8026` و`qcom,mtp`. |
| `arch/arm/configs/` | ثلاثة defconfig لـ milletwifi إضافة إلى مجموعة defconfig المنبع الكاملة. |
| `android/` | الجزآن `configs/android-base.cfg` و`configs/android-recommended.cfg` وملف README يصف استخدام `scripts/kconfig/merge_config.sh`. |
| `AndroidKernel.mk` | ربط makefile يُستخدم عند بناء النواة داخل شجرة مصدر أندرويد (`make -C kernel O=...`). يعالج أجزاء defconfig (`VARIANT_DEFCONFIG` و`DEBUG_DEFCONFIG` و`SELINUX_DEFCONFIG` و`SELINUX_LOG_DEFCONFIG` و`TIMA_DEFCONFIG`)، وتثبيت الوحدات، وتثبيت الترويسات، وإلحاق ملفات DTB بـ `zImage`. |
| `build_kernel.sh` | سكربت البناء المستقل: يضبط `ARCH=arm`، ويحدد `arm-linux-androideabi-4.9` في جذر المستودع أو `CROSS_COMPILE`، ويبني `evolution_milletwifi_defconfig` في `output/`، ثم يترجم `zImage` وملفات DTB. |
| `drivers/`، `kernel/`، `mm/`، `fs/`، `net/` إلخ. | مصادر Linux 3.4 من المنبع مع تعديلات Samsung/Qualcomm اللاحقة. |
| `COPYING` | نص رخصة GPL-2.0. |
| `Documentation/` | وثائق النواة من المنبع — ليست وثائق المشروع. |

## تدفق البناء

### مستقل (`build_kernel.sh`)

1. حلّ `CROSS_COMPILE` (‏`arm-linux-androideabi-4.9/` محلي أو في PATH).
2. `make O=output evolution_milletwifi_defconfig`
3. `make -j$(nproc) O=output` ← ينتج `output/arch/arm/boot/zImage` إضافة إلى ملفات `.dtb` لكل SKU عبر منطق `dtbs`/الإلحاق.

### داخل شجرة أندرويد (`AndroidKernel.mk`)

1. يضبط `BoardConfig.mk` الخاص بالجهاز `TARGET_KERNEL_CONFIG` (‏`evolution_milletwifi_defconfig`) و`TARGET_KERNEL_SOURCE := kernel`.
2. يستدعي بناء أندرويد `AndroidKernel.mk` الذي يهيّئ `$(KERNEL_OUT)` بالـ defconfig وأجزاء variant/debug/SELinux الاختيارية، ويبني `vmlinux`، ويثبّت الوحدات في `system/lib/modules`، ويثبّت الترويسات، ثم يشغّل `append-dtb`: لكل `msm8226-sec-milletwifieur*.dts` يستدعي `scripts/dtc/dtc` المبني حديثًا مع `-p 1024` ويلحق `zImage + dtb` في مخرجات مدمجة لكل SKU.

## اختيار شجرة الأجهزة

تُترجم ملفات DTS الستة `r00`–`r05` جميعًا؛ ويختار مُحمِّل الإقلاع ملف DTB المطابق عند الإقلاع (‏تنتج خطوة الإلحاق صورة مدمجة لكل DTS). وتحمل ملفات `.dtsi` فروق كل إصدار؛ ويوجد ملف ترويسة حساس الكاميرا `msm8226-camera-sensor-mtp-millet_eur-r02.dtsi` للمرجع/استخدام MTP.

## الحدود

- تُبنى وحدات النواة داخل الشجرة؛ ووحدات المورد تأتي من مستودعات المورد وليس هذه الشجرة.
- لا توجد عناصر GKI/KMI؛ فواجهة النواة–مساحة المستخدم ثابتة لكل بناء.
- `Documentation/` محتوى منبع ويُترك دون مساس عمدًا.

</div>
