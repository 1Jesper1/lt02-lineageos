#!/usr/bin/env python3
"""Makes the Marvell GPS files for proprietary/gps-mrvl/ from a mounted stock SM-T110 /system
(firmware T110XXUAOL1). The unmodified files are only copied; three files get a small patch:
  lib/hw/gps.default.so   6 bytes at 0x6ac   "system" -> "vendor" (path of libagps_hal.so)
  lib/libagps_hal.so      2 bytes at 0x34d770  0x0019 -> 0x012c (firmware download timer, 25 -> 300 ticks;
                          the stock value gives up before the chip has received rom.bin)
  etc/mrvl_gps_platform.conf  meUartDev = /dev/ttyS2 -> /dev/ttyS1
usage: make-gps-files.py <stock system dir> <output dir>   (then run build-shim.sh for libshim_gps.so)"""
import hashlib, os, shutil, sys
src, dst = sys.argv[1], sys.argv[2]
os.makedirs(dst, exist_ok=True)
def rd(p): return open(os.path.join(src, p), 'rb').read()
def put(name, data, sha=None):
    if sha and hashlib.sha256(data).hexdigest() != sha:
        sys.exit("checksum mismatch for %s: wrong firmware?" % name)
    open(os.path.join(dst, name), 'wb').write(data)
for f in ('libmtelif.so', 'rom.bin', 'MSLConfig.txt', 'mrvl_agps_default.conf'):
    p = {'libmtelif.so': 'lib/', }.get(f, 'etc/') + f
    put(f, rd(p))
def patch(data, off, old, new):
    if data[off:off+len(old)] != old: sys.exit("unexpected bytes at 0x%x: wrong firmware?" % off)
    return data[:off] + new + data[off+len(old):]
put('gps.default.so', patch(rd('lib/hw/gps.default.so'), 0x6ac, b'system', b'vendor'))
put('libagps_hal.so', patch(rd('lib/libagps_hal.so'), 0x34d770, b'\x19\x00', b'\x2c\x01'))
c = rd('etc/mrvl_gps_platform.conf')
if c.count(b'meUartDev = /dev/ttyS2') != 1: sys.exit("meUartDev line not found")
put('mrvl_gps_platform.conf', c.replace(b'meUartDev = /dev/ttyS2', b'meUartDev = /dev/ttyS1'))
print("done; compare with SHA256SUMS")
