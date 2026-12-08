<!-- SPDX-License-Identifier: GPL-2.0-only -->

# Building — android_kernel_samsung_milletwifi

<a id="english"></a>
## English

## Toolchain

| Tool | Version used/required | Notes |
| ---- | --------------------- | ----- |
| ARM cross compiler | `arm-linux-androideabi-4.9` (prebuilt gcc mirrored on GitHub) | CI downloads the `LineageOS/android_prebuilts_gcc_linux-x86_arm_arm-linux-androideabi-4.9` tarball; or set `CROSS_COMPILE` |
| make | GNU make | any recent version |
| bc, flex, bison, openssl headers, Python | host packages | installed by CI via `apt-get` |
| dtc | built from `scripts/dtc` during the build | no system dtc required |

Verified on the documentation machine: `gcc (Debian 14.2.0-19) 14.2.0`, GNU make, bc, flex, bison present; no ARM cross toolchain and no system `dtc`.

## Standalone build

From the repository root:

```bash
./build_kernel.sh
```

The script exports `ARCH=arm`, resolves `CROSS_COMPILE` (repo-local `arm-linux-androideabi-4.9/bin/` or PATH), then runs:

```bash
make O=output evolution_milletwifi_defconfig
make -j"$(nproc)" O=output
```

Expected outputs under `output/arch/arm/boot/`: `zImage` and one `.dtb` per milletwifi DTS. The script exits with an error if no ARM toolchain is found. It was not executed in this environment because no ARM toolchain is installed; the defconfig step was verified separately (see below).

## Manual build

```bash
export ARCH=arm
export CROSS_COMPILE=/path/to/arm-linux-androideabi-
make O=output evolution_milletwifi_defconfig   # verified: writes .config
make -j"$(nproc)" O=output                    # requires cross toolchain
make O=output arch/arm/boot/msm8226-sec-milletwifieur-r00.dtb  # single DTB (needs scripts/dtc)
```

## Defconfig verification (executed)

All three defconfigs were merged successfully in this environment:

```bash
make ARCH=arm O=output evolution_milletwifi_defconfig
make ARCH=arm O=output msm8226-sec_milletwifi_defconfig
make ARCH=arm O=output evolution_milletwifi_recovery_defconfig
```

Each printed `configuration written to .config` and exited 0.

## Building inside an Android tree

When the kernel repository sits at `kernel/` in a Evolution X tree, `device/samsung/milletwifi/BoardConfig.mk` points `TARGET_KERNEL_CONFIG` at `evolution_milletwifi_defconfig` (and `TARGET_KERNEL_RECOVERY_CONFIG` at the recovery variant). The Android build invokes `AndroidKernel.mk`, which configures `$(KERNEL_OUT)`, builds `vmlinux`/`zImage`, installs modules and headers, and appends per-SKU DTBs. Variant/debug/SELinux defconfig fragments can be supplied through the `*_DEFCONFIG` variables described in `AndroidKernel.mk`.

## CI

`.github/workflows/build-kernel.yml` runs on pushes to `main` and on manual dispatch: it installs host packages, downloads the prebuilt ARM 4.9 toolchain tarball, runs `build_kernel.sh`, and uploads `zImage` and DTBs as artifacts. The most recent recorded run on `main` succeeded.

## Troubleshooting

| Symptom | Cause | Action |
| ------- | ----- | ------ |
| `ERROR: no ARM toolchain found` | `build_kernel.sh` found neither repo-local nor PATH toolchain | Place `arm-linux-androideabi-4.9/` in repo root or export `CROSS_COMPILE` |
| `gcc: error: unrecognized argument '-mabi=aapcs-linux'` | Building `scripts/` with the host compiler | Provide an ARM `CROSS_COMPILE`; kernel scripts objects require it |
| `make dtbs` produces nothing | `dtb-y` is empty in this tree | Build DTBs via `build_kernel.sh`/`AndroidKernel.mk`, or request a single `arch/arm/boot/<name>.dtb` target |
| Missing `zImage-dtb` | `CONFIG_BUILD_ARM_APPEND_DTB_IMAGE` not set / custom append used | DTBs are concatenated by `AndroidKernel.mk`/`build_kernel.sh`, not by the Kbuild `dtbs` target |

---

<a id="arabic"></a>

<div dir="rtl" lang="ar">

## العربية

## سلسلة الأدوات

| الأداة | الإصدار المستخدم/المطلوب | ملاحظات |
| ------ | ------------------------ | ------- |
| مترجم ARM العرضي | `arm-linux-androideabi-4.9` (‏prebuilt على GitHub) | يجلبه CI من `LineageOS/android_prebuilts_gcc_linux-x86_arm_arm-linux-androideabi-4.9`؛ أو اضبط `CROSS_COMPILE` |
| make | GNU make | أي إصدار حديث |
| bc، flex، bison، ترويسات openssl، Python | حزم المضيف | يثبّتها CI عبر `apt-get` |
| dtc | يُبنى من `scripts/dtc` أثناء البناء | لا يلزم dtc نظامي |

تم التحقق على جهاز التوثيق من وجود: `gcc (Debian 14.2.0-19) 14.2.0` وGNU make وbc وflex وbison؛ ولا توجد سلسلة أدوات عرضية لـ ARM ولا `dtc` نظامي.

## البناء المستقل

من جذر المستودع:

```bash
./build_kernel.sh
```

يضبط السكربت `ARCH=arm`، ويحدد `CROSS_COMPILE` (‏`arm-linux-androideabi-4.9/bin/` محلي أو في PATH)، ثم يشغّل:

```bash
make O=output evolution_milletwifi_defconfig
make -j"$(nproc)" O=output
```

المخرجات المتوقعة تحت `output/arch/arm/boot/`: ‏`zImage` وملف `.dtb` لكل DTS من ملفات milletwifi. يخرج السكربت بخطأ إن لم يجد سلسلة أدوات ARM. لم يُنفَّذ في هذه البيئة لغياب سلسلة أدوات ARM؛ بينما تحققت خطوة defconfig بشكل منفصل (راجع أدناه).

## البناء اليدوي

```bash
export ARCH=arm
export CROSS_COMPILE=/path/to/arm-linux-androideabi-
make O=output evolution_milletwifi_defconfig   # تم التحقق: يكتب .config
make -j"$(nproc)" O=output                    # يتطلب سلسلة الأدوات العرضية
make O=output arch/arm/boot/msm8226-sec-milletwifieur-r00.dtb  # DTB واحد (يحتاج scripts/dtc)
```

## التحقق من defconfig (‏منفَّذ)

دُمجت ملفات defconfig الثلاثة بنجاح في هذه البيئة:

```bash
make ARCH=arm O=output evolution_milletwifi_defconfig
make ARCH=arm O=output msm8226-sec_milletwifi_defconfig
make ARCH=arm O=output evolution_milletwifi_recovery_defconfig
```

وطبع كل منها `configuration written to .config` وخرج بالرمز 0.

## البناء داخل شجرة أندرويد

عندما يقع مستودع النواة في `kernel/` داخل شجرة Evolution X، يشير `BoardConfig.mk` الخاص بالجهاز إلى `evolution_milletwifi_defconfig` عبر `TARGET_KERNEL_CONFIG` (‏و`TARGET_KERNEL_RECOVERY_CONFIG` لمتغير الاسترداد). يستدعي بناء أندرويد `AndroidKernel.mk` الذي يهيّئ `$(KERNEL_OUT)`، ويبني `vmlinux`/`zImage`، ويثبّت الوحدات والترويسات، ويلحق ملفات DTB لكل SKU. ويمكن توريد أجزاء defconfig للمتغيرات/debug/SELinux عبر متغيرات `*_DEFCONFIG` الموصوفة في `AndroidKernel.mk`.

## التكامل المستمر (CI)

يشغّل `.github/workflows/build-kernel.yml` عند الدفع إلى `main` وعند الطلب اليدوي: يثبّت حزم المضيف، ويحمّل حزمة سلسلة أدوات ARM 4.9 الجاهزة، ويشغّل `build_kernel.sh`، ويرفع `zImage` وملفات DTB كعناصر مخرجات. آخر تشغيل مسجّل على `main` نجح.

## استكشاف الأخطاء

| العَرَض | السبب | الإجراء |
| ------ | ----- | ------- |
| `ERROR: no ARM toolchain found` | لم يجد `build_kernel.sh` سلسلة أدوات محلية أو في PATH | ضع `arm-linux-androideabi-4.9/` في جذر المستودع أو صدّر `CROSS_COMPILE` |
| `gcc: error: unrecognized argument '-mabi=aapcs-linux'` | بناء `scripts/` بمترجم المضيف | وفّر `CROSS_COMPILE` لـ ARM؛ فكائنات سكربتات النواة تتطلبه |
| لا ينتج `make dtbs` شيئًا | ‏`dtb-y` فارغ في هذه الشجرة | ابنِ ملفات DTB عبر `build_kernel.sh`/`AndroidKernel.mk`، أو اطلب هدف `arch/arm/boot/<name>.dtb` مفردًا |
| غياب `zImage-dtb` | ‏`CONFIG_BUILD_ARM_APPEND_DTB_IMAGE` غير مضبوط / يُستخدم إلحاق مخصص | تُلحق ملفات DTB عبر `AndroidKernel.mk`/`build_kernel.sh` وليس عبر هدف Kbuild `dtbs` |

</div>
