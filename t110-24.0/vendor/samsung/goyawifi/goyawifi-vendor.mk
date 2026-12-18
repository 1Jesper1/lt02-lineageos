# SPDX-License-Identifier: Apache-2.0
#
# Firmware-only vendor configuration for Samsung Galaxy Tab 3 Lite 7.0 (SM-T110 / goyawifi).
# No proprietary userspace libraries or binaries are used on Linux 4.19.

PRODUCT_COPY_FILES += \
    vendor/samsung/goyawifi/proprietary/vendor/firmware/goya-coda7542-vpu-fw.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/goya-coda7542-vpu-fw.bin \
    vendor/samsung/goyawifi/proprietary/vendor/firmware/mrvl/sd8777_uapsta.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/mrvl/sd8777_uapsta.bin \
    vendor/samsung/goyawifi/proprietary/vendor/firmware/mrvl/cal_data.conf:$(TARGET_COPY_OUT_VENDOR)/firmware/mrvl/cal_data.conf

# GPS: the T110 has a Marvell 88L2000, not the T210's CSR chip. Stock Marvell HAL behind the lt02 wrapper
# (gps_wrapper.c loads /vendor/lib/hw/gps.sirf.so, here the stock Marvell gps.default.so with its
# libagps_hal path patched to /vendor/lib; libagps_hal.so has the 2.5 s download timer raised to 30 s).
# rom.bin is the chip firmware the HAL downloads over ttyS1.
G := vendor/samsung/goyawifi/proprietary/gps-mrvl
PRODUCT_COPY_FILES += \
    $(G)/gps.default.so:$(TARGET_COPY_OUT_VENDOR)/lib/hw/gps.sirf.so \
    $(G)/libagps_hal.so:$(TARGET_COPY_OUT_VENDOR)/lib/libagps_hal.so \
    $(G)/libmtelif.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmtelif.so \
    $(G)/libshim_gps.so:$(TARGET_COPY_OUT_VENDOR)/lib/libshim_gps_mrvl.so \
    $(G)/rom.bin:$(TARGET_COPY_OUT_SYSTEM)/etc/rom.bin \
    $(G)/MSLConfig.txt:$(TARGET_COPY_OUT_SYSTEM)/etc/MSLConfig.txt \
    $(G)/mrvl_gps_platform.conf:$(TARGET_COPY_OUT_SYSTEM)/etc/mrvl_gps_platform.conf \
    vendor/samsung/goyawifi/proprietary/vendor-lib/libstdc++.so:$(TARGET_COPY_OUT_VENDOR)/lib/libstdc++.so \
    $(G)/mrvl_agps_default.conf:$(TARGET_COPY_OUT_SYSTEM)/etc/mrvl_agps_default.conf

# Marvell GPS HAL needs libnetutils in the vendor namespace
PRODUCT_PACKAGES += libnetutils.vendor
