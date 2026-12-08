# SPDX-License-Identifier: Apache-2.0
#
# Firmware-only vendor configuration for Samsung Galaxy Tab 3 7.0 Wi-Fi (SM-T210 / lt02wifi).
# The only proprietary userspace is the GPS HAL below.
#
# sd8787_uapsta.bin: SM-T210 stock /system/etc/firmware/mrvl (Android 4.2.2 build).
#   TODO(lt02): replace with the KitKat 4.4.2 copy from a stock dump if mwifiex prefers it.
# goya-coda7542-vpu-fw.bin: CODA7542 VPU firmware, same PXA986 SoC as the SM-T110.

PRODUCT_COPY_FILES += \
    vendor/samsung/lt02wifi/proprietary/vendor/firmware/goya-coda7542-vpu-fw.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/goya-coda7542-vpu-fw.bin \
    vendor/samsung/lt02wifi/proprietary/vendor/firmware/mrvl/sd8787_uapsta.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/mrvl/sd8787_uapsta.bin     vendor/samsung/lt02wifi/proprietary/etc/sirfgps.conf:$(TARGET_COPY_OUT_SYSTEM)/etc/sirfgps.conf     vendor/samsung/lt02wifi/proprietary/lib/hw/csr.cpd.so:$(TARGET_COPY_OUT_VENDOR)/lib/hw/csr.cpd.so     vendor/samsung/lt02wifi/proprietary/lib/hw/gps.sirf.so:$(TARGET_COPY_OUT_VENDOR)/lib/hw/gps.sirf.so

# sirfgps.conf: UART_DRIVER=/dev/ttyS1 and CONTROL_PLANE=0 (stock T210XXBOB1 otherwise)

# Copy of the platform libstdc++ (built from bionic): the GPS blob needs it in the vendor namespace.
PRODUCT_COPY_FILES += vendor/samsung/lt02wifi/proprietary/vendor-lib/libstdc++.so:$(TARGET_COPY_OUT_VENDOR)/lib/libstdc++.so
