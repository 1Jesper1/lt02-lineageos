# vendor/samsung/goyawifi

Copy `samsung/goyawifi/` from here to `<tree>/vendor/samsung/goyawifi/` (makefiles only) and put
these files under its `proprietary/` directory. `SHA256SUMS` lists their checksums.

    proprietary/vendor/firmware/goya-coda7542-vpu-fw.bin
    proprietary/vendor/firmware/mrvl/sd8777_uapsta.bin
    proprietary/vendor/firmware/mrvl/cal_data.conf

GPS (added in beta 4; the SM-T110 has a Marvell 88L2000 GPS chip, not the CSR chip of the SM-T210).
Take these from the stock SM-T110 system partition (`/system/lib`, `/system/lib/hw`, `/system/etc`):

    proprietary/gps-mrvl/gps.default.so       (lib/hw/gps.default.so)
    proprietary/gps-mrvl/libagps_hal.so       (lib/libagps_hal.so)
    proprietary/gps-mrvl/libmtelif.so         (lib/libmtelif.so)
    proprietary/gps-mrvl/rom.bin              (etc/rom.bin, the GPS chip firmware)
    proprietary/gps-mrvl/MSLConfig.txt        (etc/MSLConfig.txt)
    proprietary/gps-mrvl/mrvl_gps_platform.conf, mrvl_agps_default.conf  (etc/)
    proprietary/vendor-lib/libstdc++.so      (needed by the stock GPS HAL; a copy of the T110 stock libstdc++.so is expected to work,
                                              our exact copy is identified by its checksum in SHA256SUMS)

`proprietary/gps-mrvl/libshim_gps.so` is not from the stock firmware: it is a small shim of our own
(androidGetTid and stub SSL_* symbols that the stock HAL imports); its source is not published yet.
The checksums of all of them are in `SHA256SUMS`.

We took them from the `android_vendor_samsung_goyawifi` repository of
https://github.com/samsung-goya . They belong to their vendors and come without a
redistribution licence.
