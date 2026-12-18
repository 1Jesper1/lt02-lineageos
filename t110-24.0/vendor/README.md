# vendor/samsung/goyawifi

Copy `samsung/goyawifi/` from here to `<tree>/vendor/samsung/goyawifi/` (makefiles only) and put
these files under its `proprietary/` directory. `SHA256SUMS` lists their checksums.

    proprietary/vendor/firmware/goya-coda7542-vpu-fw.bin
    proprietary/vendor/firmware/mrvl/sd8777_uapsta.bin
    proprietary/vendor/firmware/mrvl/cal_data.conf

GPS (added in beta 4; the SM-T110 has a Marvell 88L2000 GPS chip, not the CSR chip of the SM-T210).
The files in `proprietary/gps-mrvl/` come from the stock firmware T110XXUAOL1, with three small patches.
Mount the stock `system.img` (unsparsed) and run, from this folder's parent:

    python3 gps/make-gps-files.py <mounted stock system> <tree>/vendor/samsung/goyawifi/proprietary/gps-mrvl
    CLANG=<tree>/prebuilts/clang/host/linux-x86/clang-r596125/bin/clang gps/build-shim.sh
    cp gps/libshim_gps.so <tree>/vendor/samsung/goyawifi/proprietary/gps-mrvl/

The script verifies the bytes it patches (gps.default.so: path `/system/lib` to `/vendor/lib`;
libagps_hal.so: firmware download timer 25 to 300 ticks; mrvl_gps_platform.conf: `meUartDev` ttyS2 to ttyS1)
and the results match `SHA256SUMS`. `libshim_gps.so` is our own code (`gps/gps_shim_mrvl.c`: androidGetTid
and empty SSL_* stubs that the HAL imports; secure A-GPS is therefore not supported).

`proprietary/vendor-lib/libstdc++.so` is not from the stock firmware (that one is much older). It is the
`libstdc++.so` that the LineageOS build itself makes: after a first build copy
`out/target/product/goyawifi/system/lib/libstdc++.so` there (checksum in `SHA256SUMS`).

We took them from the `android_vendor_samsung_goyawifi` repository of
https://github.com/samsung-goya . They belong to their vendors and come without a
redistribution licence.
