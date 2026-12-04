# مكونات العتاد ودرايفراتها — milletwifi (SM-T330)

مرجع يربط كل مكوّن هاردوير في الجهاز بالدرايفر وملف DTS/الإعداد المسؤول عنه. المصادر: `lineage_milletwifi_defconfig` + ملفات `dts/msm8226/`.

## 1. المعالج والذاكرة

| المكوّن | التفاصيل | الكود/الدرايفر |
|---|---|---|
| SoC | Qualcomm MSM8226 / APQ8026 — Quad Cortex-A7 @ ~1.2GHz | `CONFIG_ARCH_MSM8226`، `arch/arm/mach-msm/` |
| GPU | Adreno 305 | KGSL — `CONFIG_KGSL_PER_PROCESS_PAGE_TABLE`، `msm8226-gpu.dtsi` |
| Modem | Integrated (PRIME) | `CONFIG_MSM_PIL_PRONTO`, SMD/RPM — `msm-pm8226*.dtsi` |
| Wi-Fi / BT | Qualcomm WCNSS (Primo/pronto) | `CONFIG_WCNSS_CORE_PRONTO`, `CONFIG_PRIMA_WLAN_11AC_HIGH_TP`, `CONFIG_PRONTO_WLAN=m` |
| NAND/eMMC | SDCC | `drivers/mmc/host/sdhci-msm.c` — `CONFIG_MMC_SDHCI_MSM` |

## 2. الشاشة

| المكوّن | التفاصيل | المصدر |
|---|---|---|
| Panel | WXGA 1280×800 TFT | `dsi_panel_sdc_wxga_video.dtsi`، `msm8226-mdss.dtsi` |
| Display engine | MDSS | `drivers/video/msm/mdss/` — `mdss_sdc_wxga_dsi_panel.c` |
| Backlight | LP8556 | `drivers/video/msm/mdss/LP8556-backlight.c` |

## 3. الكاميرات

| الكاميرا | الحساس | المصدر |
|---|---|---|
| أمامية | Samsung S5K4ECGX (YUV) | `drivers/media/platform/msm/camera_v2/sensor/s5k4ecgx_yuv.c` |
| خلفية | Samsung SR130PC20 | `CONFIG_SR130PC20`, `sensor/sr130pc20_yuv.c` |
| ISP | MSM CPP/CCI/CSIPHY/CSID | `CONFIG_MSM_CPP/CCI/CSIPHY/CSID` |
| Flash | MPC/torch | `camera_v2/flash/` |

## 4. الصوت

| المكوّن | التفاصيل | المصدر |
|---|---|---|
| Codec | WCD9306 + MAX98504 amplifier | `CONFIG_SND_SOC_WCD9306`, `CONFIG_SND_SOC_MAX98504` |
| Audio DSP | QDSP6V2 | `CONFIG_SND_SOC_QDSP6V2`, `sound/soc/msm/qdsp6v2/` |
| Machine driver | msm8226 | `CONFIG_SND_SOC_MSM8226`, `sound/soc/msm/msm8226.c` |
| IR receiver | MC96FR116 | `CONFIG_IR_REMOCON_MC96FR116`, `drivers/irda/ir_remote_mc96fr116.c` |

## 5. الإدخال (Input)

| المكوّن | التفاصيل | المصدر |
|---|---|---|
| Touchscreen | Samsung/Melfas MMS252 | `CONFIG_TOUCHSCREEN_MMS252`, `drivers/input/touchscreen/mms252.c` |
| Capacitive buttons | Cypress CYTTSP4 (I2C) | `CONFIG_TOUCHSCREEN_CYPRESS_CYTTSP4_I2C` |
| GPIO keys | Power + volume | `CONFIG_INPUT_GPIO`, DTS `gpio-keys` |

## 6. الحساسات

| الحساس | التفاصيل | المصدر |
|---|---|---|
| Accelerometer + Magnetometer | AKM AK09911C (9-axis) | `CONFIG_SENSORS_AKM*`، `drivers/sensors/ak09911c.c` |
| ALS/Proximity | TAOS TMD3782 | `CONFIG_SENSORS_TAOS_TMD3782`، `drivers/sensors/taos_tmd3782.c` |
| Hall | `CONFIG_SENSORS_HALL` |
| Fuel gauge | Maxim MAX77824 (QPNP BMS) | `CONFIG_QPNP_BMS`, `drivers/power/qpnp-bms.c` |
| Battery temp | THermistor | `CONFIG_SEC_THERMISTOR`، `sec_thermistor_8226.c`, `msm8226-thermistor.c` |
| ADC | QPNP ADC | `CONFIG_SENSORS_QPNP_ADC_VOLTAGE/CURRENT` |

## 7. الطاقة والشحن

| المكوّن | التفاصيل | المصدر |
|---|---|---|
| Charger IC | SMB358 | `CONFIG_CHARGER_SMB358`, `drivers/battery/smb358_charger.c` |
| PMIC | PM8226 + PM8019 | `msm-pm8226*.dtsi`، `CONFIG_QPNP_POWER_ON`, `CONFIG_QPNP_PWM` |
| Battery data | 3000mAh / palladium | `batterydata-*.dtsi` |
| DVFS | `CONFIG_SEC_DVFS`, `CONFIG_CPU_FREQ_MSM`, `devfreq_cpubw.c` |

## 8. الاتصالات

| المكوّن | التفاصيل | المصدر |
|---|---|---|
| USB OTG | DWC3 | `drivers/usb/dwc3/` |
| USB gadget | MTP/ADB/Accessories | `CONFIG_USB_GADGET`, `functionfs` |
| MUIC/USB switch | SM5502 | `CONFIG_MUIC_SM5502_SUPPORT_LANHUB_TA`, `sec-switch-77828.c` |
| UART/JTAG | MSM serial debugger | `CONFIG_MSM_SERIAL_DEBUGGER` |

## 9. أخرى

| المكوّن | التفاصيل | المصدر |
|---|---|---|
| Vibrator | DRV2600/ERM | `CONFIG_VIBRATOR` / `drivers/motor/` |
| SD card | SDCC1/SDCC2 | `CONFIG_MMC_MSM_SDC1/SDC2_SUPPORT` |
| SIM | غير موجود (WiFi فقط) | — |
