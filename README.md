<!-- SPDX-License-Identifier: GPL-2.0-only -->

# android_kernel_samsung_milletwifi

<a id="english"></a>
## English

Linux 3.4 kernel for the Samsung Galaxy Tab 4 8.0 Wi-Fi (milletwifi), used by the LineageOS 18.1 port.

[العربية](#arabic)

## Overview

This repository contains a Linux 3.4.113 kernel tree derived from the Samsung/Qualcomm MSM8226 (Snapdragon 400) platform sources, trimmed and tuned for the `milletwifi` device (SM-T330). It provides:

- Three ARM defconfigs: `lineage_milletwifi_defconfig` (normal image), `lineage_milletwifi_recovery_defconfig` (recovery image), and `msm8226-sec_milletwifi_defconfig`.
- Device-tree sources for six board revisions (`msm8226-sec-milletwifieur-r00` through `r05`) under `arch/arm/boot/dts/msm8226/`.
- MSM8226 machine support including `board-millet-gpiomux.c` pin-mux configuration for milletwifi.
- Two build paths: a standalone script (`build_kernel.sh`) for direct kernel builds, and `AndroidKernel.mk` for builds inside an Android source tree.
- Android config fragments in `android/configs/` per the kernel's Android configuration guide.

The tree predates GKI/KMI; there are no `abi_gki_*` symbol lists or `gki_defconfig` files.

## Status and verification scope

- Verified in this repository: kernel version from the top-level `Makefile`; all three defconfig targets merge cleanly with `make ARCH=arm O=<dir> <defconfig>` (tested with host gcc 14.2.0, GNU make, bc, flex, bison).
- Reported: the GitHub Actions workflow `build-kernel.yml` builds `zImage` and DTBs on pushes to `main`; the most recent recorded run on `main` completed successfully.
- Not verified locally: a full kernel or DTB compile — no ARM cross toolchain (`arm-linux-androideabi-*`) is installed on the machine used for documentation. On-device boot is untested.

## Features

- ARMv7 (Cortex-A7) kernel with MSM8226 platform support, binder/HWBinder/vndbinder, Android logger, persistent RAM and RAM console.
- Preemptible kernel (`CONFIG_PREEMPT=y`) with `HZ=1000`.
- Per-SKU device trees appended to `zImage` at build time.
- Modules enabled (`CONFIG_MODULES=y`); recovery and normal images use separate defconfigs.

See [docs/01-architecture.md](docs/01-architecture.md) for the tree layout and build flow.

## Architecture

```
+------------------+     +---------------------+     +----------------------+
|  Bootloader      | --> |  boot.img (zImage + | --> |  Android userspace   |
|  (stock)         |     |  appended DTB)      |     |  (LineageOS 18.1)    |
+------------------+     +----------+----------+     +----------------------+
                                   |
                    +--------------+--------------+
                    |                             |
            +-------v--------+            +-------v--------+
            | 6x DTB (r00-   |            | Kernel modules |
            | r05) built by  |            | (.ko, vendor)  |
            | AndroidKernel  |            +----------------+
            | .mk / build_   |
            | kernel.sh      |
            +----------------+
```

## Devices

| Device (codename / model) | SoC | Architecture | DTS file | defconfig | UART / console | Storage | Build verified | Runtime verified | Hardware status |
| ------------------------- | --- | ------------ | -------- | --------- | -------------- | ------- | -------------- | ---------------- | --------------- |
| milletwifi / SM-T330 (Tab 4 8.0 Wi-Fi) | Qualcomm MSM8226 (Snapdragon 400) | ARMv7 | `arch/arm/boot/dts/msm8226/msm8226-sec-milletwifieur-r00.dts` (six SKU revisions r00–r05) | `arch/arm/configs/lineage_milletwifi_defconfig` | Not documented in this repository | eMMC | defconfig merge only; full build via CI on `main` reported green | No — no emulator target | Not tested on hardware |

## Getting started

Requirements for a standalone build: an ARM cross toolchain (`arm-linux-androideabi-4.9`, as used by CI) or `CROSS_COMPILE` pointing to one, plus `make`, `bc`, `flex`, `bison`, `openssl`, and Python.

```bash
# Standalone build (from repository root):
./build_kernel.sh
# or manually:
make ARCH=arm O=output lineage_milletwifi_defconfig
make -j"$(nproc)" ARCH=arm O=output
```

`build_kernel.sh` was not executed in this environment (no ARM toolchain); its steps were verified by reading the script. Inside an Android tree the kernel is built through `AndroidKernel.mk` invoked by the device configuration. See [docs/03-building.md](docs/03-building.md).

## Repository layout

```
android_kernel_samsung_milletwifi/
├── Makefile                  # kernel version 3.4.113, top-level build
├── arch/arm/                 # ARM architecture, MSM8226 machine, DTS
├── android/                  # Android config fragments (android-base/recommended.cfg)
├── AndroidKernel.mk          # in-tree Android build glue
├── build_kernel.sh           # standalone build script
├── drivers/ kernel/ mm/ ...  # upstream kernel sources (GPL-2.0)
├── COPYING                   # GPL-2.0 license text
├── Documentation/            # upstream kernel documentation (not project docs)
├── docs/                     # project documentation
└── scripts/                  # check-docs.sh tooling
```

## Customizing for a device

Kernel behavior is selected by defconfig (`arch/arm/configs/`). Device-tree changes go under `arch/arm/boot/dts/msm8226/` with a matching `.dtsi` include; board-specific pinmux lives in `arch/arm/mach-msm/board-millet-gpiomux.c`. See [docs/06-device-tree-and-config-reference.md](docs/06-device-tree-and-config-reference.md).

## Known limitations

- No local full build was possible (missing ARM toolchain); rely on CI or provide `CROSS_COMPILE`.
- `make dtbs` builds no blobs by itself (`dtb-y` is empty); DTBs are produced by the `AndroidKernel.mk`/`build_kernel.sh` dtc loop.
- No GKI/KMI interface; kernel–userspace coupling is fixed per build.
- On-device boot, suspend, camera, and radio behavior are unverified.

## Safety and disclaimer

A wrong kernel image or DTB can prevent the device from booting; recovery requires a working recovery image or flash tooling. No command touching physical hardware was executed. Flashing is at your own risk.

## Documentation index

| Document | Description |
| -------- | ----------- |
| [docs/01-architecture.md](docs/01-architecture.md) | Kernel tree structure, MSM8226 support, and build flow |
| [docs/03-building.md](docs/03-building.md) | Standalone and in-tree build instructions and troubleshooting |
| [docs/06-device-tree-and-config-reference.md](docs/06-device-tree-and-config-reference.md) | Defconfigs, DTS files, and Android config fragments reference |
| [docs/09-hardware-bring-up.md](docs/09-hardware-bring-up.md) | Unexecuted checklist for verifying on real hardware |
| [docs/12-licensing.md](docs/12-licensing.md) | License classification and redistribution notes |
| [CONTRIBUTING.md](CONTRIBUTING.md) | How to contribute changes and submit patches |
| [SECURITY.md](SECURITY.md) | How to report security issues |
| [NOTICE](NOTICE) | Copyright and attribution notices |

## Contributing and security reporting

Contributions are submitted as pull requests to the GitHub repository (`github.com/mohammed-abdelghani/android_kernel_samsung_milletwifi`). Upstream kernel contribution rules (including `scripts/checkpatch.pl` style) apply to kernel code; see [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md).

## License

The kernel is licensed under GPL-2.0 (see [COPYING](COPYING)); device-tree files carry GPL-2.0 headers. Android userspace components have their own licenses. Distributing a combined Android image creates GPL source-offer obligations for kernel components; this documentation makes no legal claims and has not been reviewed by counsel. See [docs/12-licensing.md](docs/12-licensing.md).

## Credits

The Linux Foundation and Code Aurora Forum for the MSM8226 platform code per file headers; Samsung for device-specific drivers and DTS; LineageOS community for the port.

---

<a id="arabic"></a>

<div dir="rtl" lang="ar">

## العربية

نواة Linux 3.4 لـ Samsung Galaxy Tab 4 8.0 Wi-Fi (‏milletwifi‏)، المستخدمة في نقل LineageOS 18.1.

[English](#english)

## نظرة عامة

يحتوي هذا المستودع على شجرة نواة Linux 3.4.113 مشتقة من مصادر منصة Samsung/Qualcomm MSM8226 (‏Snapdragon 400‏)، ومقتطعة ومضبوطة لجهاز `milletwifi` (‏SM-T330‏). ويوفّر:

- ثلاثة defconfig لمعمارية ARM: `lineage_milletwifi_defconfig` (‏الصورة العادية)، و`lineage_milletwifi_recovery_defconfig` (‏صورة الاسترداد)، و`msm8226-sec_milletwifi_defconfig`.
- مصادر شجرة الأجهزة لستة إصدارات لوحة (`msm8226-sec-milletwifieur-r00` إلى `r05`) تحت `arch/arm/boot/dts/msm8226/`.
- دعم منصة MSM8226 بما فيه `board-millet-gpiomux.c` لتكوين الأطراف (pin-mux) الخاص بـ milletwifi.
- مسارا بناء: سكربت مستقل (`build_kernel.sh`) لبناء النواة مباشرة، و`AndroidKernel.mk` للبناء داخل شجرة مصدر أندرويد.
- أجزاء تهيئة أندرويد في `android/configs/` وفق دليل تهيئة النواة الخاص بأندرويد.

تسبق الشجرة عهد GKI/KMI؛ فلا توجد قوائم رموز `abi_gki_*` ولا ملفات `gki_defconfig`.

## حالة المشروع ونطاق التحقق

- تم التحقق في هذا المستودع: إصدار النواة من `Makefile` الجذري؛ ونجاح دمج أهداف defconfig الثلاثة عبر `make ARCH=arm O=<dir> <defconfig>` (‏اختُبرت بمترجم gcc 14.2.0 للمضيف وGNU make وbc وflex وbison).
- مذكور في المستودع ولم يُعَد تشغيله: سير عمل GitHub Actions `build-kernel.yml` يبني `zImage` وملفات DTB عند الدفع إلى `main`؛ وآخر تشغيل مسجّل على `main` اكتمل بنجاح.
- لم يتم التحقق محليًا: ترجمة كاملة للنواة أو DTB — فلا توجد سلسلة أدوات عرضية لـ ARM (`arm-linux-androideabi-*`) على الجهاز المستخدم في التوثيق. الإقلاع على جهاز فعلي غير مختبر.

## المزايا

- نواة ARMv7 (‏Cortex-A7‏) بدعم منصة MSM8226، وbinder/HWBinder/vndbinder، ومسجّل أندرويد (logger)، وذاكرة RAM دائمة ووحدة تحكم RAM console.
- نواة قابلة للاستباق (`CONFIG_PREEMPT=y`) مع `HZ=1000`.
- أشجار أجهزة لكل SKU تُلحق بـ `zImage` وقت البناء.
- الوحدات مفعّلة (`CONFIG_MODULES=y`)؛ وتستخدم الصورتان العادية والاسترداد defconfig منفصلين.

راجع [docs/01-architecture.md](docs/01-architecture.md) لهيكل الشجرة وتدفق البناء.

## المعمارية

```
+------------------+     +---------------------+     +----------------------+
|  Bootloader      | --> |  boot.img (zImage + | --> |  Android userspace   |
|  (stock)         |     |  appended DTB)      |     |  (LineageOS 18.1)    |
+------------------+     +----------+----------+     +----------------------+
                                   |
                    +--------------+--------------+
                    |                             |
            +-------v--------+            +-------v--------+
            | 6x DTB (r00-   |            | Kernel modules |
            | r05) built by  |            | (.ko, vendor)  |
            | AndroidKernel  |            +----------------+
            | .mk / build_   |
            | kernel.sh      |
            +----------------+
```

## الأجهزة

| الجهاز (الاسم الرمزي / الطراز) | المعالج | المعمارية | ملف DTS | defconfig | UART / وحدة التحكم | التخزين | التحقق من البناء | التحقق من التشغيل | حالة العتاد الفعلي |
| ----------------------------- | ------ | --------- | ------- | --------- | ------------------ | ------- | ---------------- | ----------------- | ----------------- |
| milletwifi / SM-T330 (‏Tab 4 8.0 Wi-Fi) | Qualcomm MSM8226 (Snapdragon 400) | ARMv7 | `arch/arm/boot/dts/msm8226/msm8226-sec-milletwifieur-r00.dts` (‏ستة إصدارات SKU‏ r00–r05) | `arch/arm/configs/lineage_milletwifi_defconfig` | غير موثّق في هذا المستودع | eMMC | دمج defconfig فقط؛ والبناء الكامل عبر CI على `main` مذكور أنه نجح | لا — لا يوجد هدف محاكاة | لم يُختبر على عتاد فعلي |

## البدء السريع

متطلبات البناء المستقل: سلسلة أدوات عرضية لـ ARM (`arm-linux-androideabi-4.9` كما يستخدمها CI) أو `CROSS_COMPILE` يشير إلى واحدة، بالإضافة إلى `make` و`bc` و`flex` و`bison` و`openssl` وPython.

```bash
# بناء مستقل (من جذر المستودع):
./build_kernel.sh
# أو يدويًا:
make ARCH=arm O=output lineage_milletwifi_defconfig
make -j"$(nproc)" ARCH=arm O=output
```

لم يُنفَّذ `build_kernel.sh` في هذه البيئة (‏لا توجد سلسلة أدوات ARM‏)؛ وتحققت خطواته بقراءة السكربت. وداخل شجرة أندرويد تُبنى النواة عبر `AndroidKernel.mk` الذي يستدعيه تهيئة الجهاز. راجع [docs/03-building.md](docs/03-building.md).

## هيكل المستودع

```
android_kernel_samsung_milletwifi/
├── Makefile                  # إصدار النواة 3.4.113، البناء الجذري
├── arch/arm/                 # معمارية ARM، آلة MSM8226، ملفات DTS
├── android/                  # أجزاء تهيئة أندرويد (‏android-base/recommended.cfg)
├── AndroidKernel.mk          # ربط البناء داخل شجرة أندرويد
├── build_kernel.sh           # سكربت البناء المستقل
├── drivers/ kernel/ mm/ ...  # مصادر النواة من المنبع (‏GPL-2.0)
├── COPYING                   # نص رخصة GPL-2.0
├── Documentation/            # وثائق النواة من المنبع (ليست وثائق المشروع)
├── docs/                     # وثائق المشروع
└── scripts/                  # أدوات check-docs.sh
```

## تخصيص جهاز

يُختار سلوك النواة عبر defconfig (`arch/arm/configs/`). وتذهب تغييرات شجرة الأجهزة تحت `arch/arm/boot/dts/msm8226/` مع ملف `.dtsi` مرافق؛ ويقع تهيئة الأطراف الخاصة باللوحة في `arch/arm/mach-msm/board-millet-gpiomux.c`. راجع [docs/06-device-tree-and-config-reference.md](docs/06-device-tree-and-config-reference.md).

## القيود المعروفة

- لم يكن البناء الكامل ممكنًا محليًا (‏سلسلة أدوات ARM غائبة)؛ اعتمد على CI أو وفّر `CROSS_COMPILE`.
- لا يبني `make dtbs` أي ملفات ثنائية بنفسه (`dtb-y` فارغ)؛ وتُنتج ملفات DTB عبر حلقة dtc في `AndroidKernel.mk`/`build_kernel.sh`.
- لا يوجد GKI/KMI؛ فاقتران النواة بمساحة المستخدم ثابت لكل بناء.
- الإقلاع على جهاز فعلي ووظائف السكون والكاميرا والراديو غير متحققة.

## السلامة وإخلاء المسؤولية

صورة نواة أو DTB خاطئة قد تمنع الجهاز من الإقلاع؛ والاسترداد يتطلب صورة recovery عاملة أو أدوات فلاش. لم يُنفَّذ أي أمر يمس عتادًا فعليًا. الفلاش على مسؤوليتك الخاصة.

## فهرس الوثائق

| الوثيقة | الوصف |
| ------- | ----- |
| [docs/01-architecture.md](docs/01-architecture.md) | هيكل شجرة النواة ودعم MSM8226 وتدفق البناء |
| [docs/03-building.md](docs/03-building.md) | تعليمات البناء المستقل وداخل الشجرة واستكشاف الأخطاء |
| [docs/06-device-tree-and-config-reference.md](docs/06-device-tree-and-config-reference.md) | مرجع defconfig وملفات DTS وأجزاء تهيئة أندرويد |
| [docs/09-hardware-bring-up.md](docs/09-hardware-bring-up.md) | قائمة تحقق غير منفَّذة للتحقق على عتاد حقيقي |
| [docs/12-licensing.md](docs/12-licensing.md) | تصنيف التراخيص وملاحظات إعادة التوزيع |
| [CONTRIBUTING.md](CONTRIBUTING.md) | كيفية المساهمة وإرسال التصحيحات |
| [SECURITY.md](SECURITY.md) | كيفية الإبلاغ عن الثغرات الأمنية |
| [NOTICE](NOTICE) | إشعارات حقوق النشر والإسناد |

## المساهمة والإبلاغ الأمني

تُقدَّم المساهمات كطلبات سحب إلى مستودع GitHub (`github.com/mohammed-abdelghani/android_kernel_samsung_milletwifi`). وتسري قواعد المساهمة في النواة من المنبع (‏بما فيها أسلوب `scripts/checkpatch.pl`‏) على شيفرة النواة؛ راجع [CONTRIBUTING.md](CONTRIBUTING.md) و[SECURITY.md](SECURITY.md).

## الترخيص

النواة مرخّصة بـ GPL-2.0 (راجع [COPYING](COPYING))؛ وتحمل ملفات شجرة الأجهزة ترويسات GPL-2.0. ولمكوّنات مساحة مستخدم أندرويد تراخيصها الخاصة. ويؤدي توزيع صورة أندرويد مدمجة إلى التزامات نشر الشيفرة لمكوّنات النواة؛ ولا تقدّم هذه الوثائق ادعاءات قانونية ولم تُراجَع من مستشار قانوني. راجع [docs/12-licensing.md](docs/12-licensing.md).

## الاعتمادات

The Linux Foundation وCode Aurora Forum لشيفرة منصة MSM8226 وفق رؤوس الملفات؛ وSamsung لمشغّلات الجهاز وملفات DTS؛ ومجتمع LineageOS للنقل.

</div>
