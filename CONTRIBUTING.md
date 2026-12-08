<!-- SPDX-License-Identifier: GPL-2.0-only -->

# Contributing — android_kernel_samsung_milletwifi

<a id="english"></a>
## English

## How to contribute

Submit changes as pull requests to the GitHub repository (`github.com/mohammed-abdelghani/android_kernel_samsung_milletwifi`), targeting `lineage-18.1` or `main` as appropriate.

## Kernel code rules

- Kernel source changes should follow upstream Linux style: run `scripts/checkpatch.pl --strict` on patches and `scripts/get_maintainer.pl` to find reviewers.
- Preserve SPDX/license headers in new files; kernel code is GPL-2.0.
- Device-tree changes go under `arch/arm/boot/dts/msm8226/`; keep `.dts`/`.dtsi` pairs consistent and validate with `make dtbs` where a toolchain is available.
- Defconfig changes belong in `arch/arm/configs/`; regenerate with `make ARCH=arm O=<dir> <defconfig>` then `savedefconfig` if appropriate.
- Do not modify `Documentation/` (upstream content) for project-specific notes; use `docs/` instead.

## Build verification

The `build-kernel.yml` workflow builds the kernel on pushes to `main`. Before submitting kernel changes, verify at minimum that the affected defconfig merges (`make ARCH=arm O=<dir> <defconfig>`) and, when a toolchain is available, that `build_kernel.sh` completes.

## Commit style

Follow the existing history: short imperative subjects such as `kernel: enable taskstats for better accounting`.

---

<a id="arabic"></a>

<div dir="rtl" lang="ar">

## العربية

## كيفية المساهمة

قدّم التغييرات كطلبات سحب إلى مستودع GitHub (`github.com/mohammed-abdelghani/android_kernel_samsung_milletwifi`) مستهدفًا `lineage-18.1` أو `main` حسب المناسبة.

## قواعد شيفرة النواة

- يجب أن تتبع تغييرات شيفرة النواة أسلوب Linux من المنبع: شغّل `scripts/checkpatch.pl --strict` على التصحيحات و`scripts/get_maintainer.pl` لإيجاد المراجعين.
- حافظ على ترويسات SPDX/الترخيص في الملفات الجديدة؛ شيفرة النواة GPL-2.0.
- تغييرات شجرة الأجهزة تكون تحت `arch/arm/boot/dts/msm8226/`؛ حافظ على اتساق أزواج `.dts`/`.dtsi` وتحقق عبر `make dtbs` عند توفر سلسلة الأدوات.
- تغييرات defconfig تكون في `arch/arm/configs/`؛ أعد توليدها عبر `make ARCH=arm O=<dir> <defconfig>` ثم `savedefconfig` عند الحاجة.
- لا تعدّل `Documentation/` (‏محتوى منبع) لملاحظات خاصة بالمشروع؛ استخدم `docs/` بدلًا منها.

## التحقق من البناء

يبني سير عمل `build-kernel.yml` النواة عند الدفع إلى `main`. وقبل إرسال تغييرات النواة، تحقق على الأقل من دمج defconfig المتأثر (`make ARCH=arm O=<dir> <defconfig>`) وعند توفر سلسلة الأدوات من اكتمال `build_kernel.sh`.

## أسلوب الالتزامات

اتبع السجل الحالي: عناوين أمرية قصيرة مثل `kernel: enable taskstats for better accounting`.

</div>
