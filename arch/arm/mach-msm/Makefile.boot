# MSM8226 — Samsung Galaxy Tab 4 8.0 WiFi (milletwifi, SM-T330)
# This kernel tree is focused on a single device: milletwifi only.

   zreladdr-$(CONFIG_ARCH_MSM8226)	:= 0x00008000

dtb-$(CONFIG_ARCH_MSM8226)	+= msm8226-sec-milletwifieur-r00.dtb
dtb-$(CONFIG_ARCH_MSM8226)	+= msm8226-sec-milletwifieur-r01.dtb
dtb-$(CONFIG_ARCH_MSM8226)	+= msm8226-sec-milletwifieur-r02.dtb
dtb-$(CONFIG_ARCH_MSM8226)	+= msm8226-sec-milletwifieur-r03.dtb
dtb-$(CONFIG_ARCH_MSM8226)	+= msm8226-sec-milletwifieur-r04.dtb
dtb-$(CONFIG_ARCH_MSM8226)	+= msm8226-sec-milletwifieur-r05.dtb
