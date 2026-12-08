# vendor/samsung/lt02wifi

Copy `samsung/lt02wifi/` from here to `<tree>/vendor/samsung/lt02wifi/` (makefiles only) and put
the files below under its `proprietary/` directory. `SHA256SUMS` lists what we used. They belong
to their vendors and come without a redistribution licence.

| File | Where it comes from |
|---|---|
| vendor/firmware/mrvl/sd8787_uapsta.bin | SM-T210 stock KitKat, /system/etc/firmware/mrvl/ |
| vendor/firmware/goya-coda7542-vpu-fw.bin | SM-T110 (goyawifi) LineageOS 16.0, /system/vendor/firmware/ |
| lib/hw/gps.sirf.so | SM-T210 stock T210XXBOB1, /system/lib/hw/gps.default.so, renamed |
| lib/hw/csr.cpd.so | same stock, /system/lib/hw/ |
| etc/sirfgps.conf | same stock, /system/etc/; set UART_DRIVER=/dev/ttyS1 and CONTROL_PLANE=0 (so its checksum depends on your edit) |
| vendor-lib/libstdc++.so | a copy of libstdc++.so for the GPS library in /vendor/lib; take `system/lib/libstdc++.so` from a build output |

`extract-files.sh` in the device tree automates part of this; its comments show the two passes.
It regenerates the makefiles, so compare them with the ones here afterwards.
