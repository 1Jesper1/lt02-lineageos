# Building LineageOS 16.0 for the SM-T210 (lt02wifi)

These steps have **not** been run from a fresh sync; our build tree was set up by hand.

## Known problems (read first)
- Powers off under heavy CPU load on battery (seen on our one tablet; cause not established).
- Camera: low video resolution and frame rate, slow full-size photo, can stall under load.
- Do not play 1080p video: it once crashed system processes.
- Light sensor and USB host do not work.
- SELinux is permissive.
- Charge temperature cut-off only seen working with a faked reading. Do not charge unattended.
- With GApps: swipe typing is off on this CPU, and current Google apps are slow with 1 GB RAM.
- The T210R is untested, whatever the boot logo says.

## 1. Host
Ubuntu 20.04, about 200 GB free, the usual LineageOS 16.0 packages, plus `python-mako` (python2),
`ccache` and `repo`.

## 2. Sources
    mkdir -p ~/android/lineage && cd ~/android/lineage
    repo init -u https://github.com/LineageOS/android.git -b lineage-16.0
    mkdir -p .repo/local_manifests
    cp <this folder>/local_manifest.xml .repo/local_manifests/lt02wifi.xml
    repo sync -c

## 3. Patches to LineageOS projects
Set `P` to the `patches` folder here.

| Folder | Project | Base commit | Purpose |
|---|---|---|---|
| system-bt | system/bt | 269bcb0debd5 | Bluetooth without LE |
| frameworks-base | frameworks/base | ea0de66d71ac | no black screen after the boot animation |
| hardware-interfaces | hardware/interfaces | 247f33da7092 | GPS shim; without it Android never finishes booting |
| LatinIME | packages/inputmethods/LatinIME | 28aa82a0a953 | keyboard survives GApps without hardware divide |
| build-make | build/make | see patch | optional: build host name |

    git -C system/bt apply $P/system-bt/*.patch
    git -C frameworks/base apply $P/frameworks-base/*.patch
    git -C hardware/interfaces apply $P/hardware-interfaces/*.patch
    git -C packages/inputmethods/LatinIME apply $P/LatinIME/*.patch
    git -C build/make apply $P/build-make/*.patch

`device/samsung/lt02wifi` must be a real directory. Behind a symlink the build silently skips its
Android.mk files and the boot image lacks fstab and init scripts.

## 4. Proprietary files
See `vendor/README.md`.

## 5. Build
    source build/envsetup.sh
    lunch lineage_lt02wifi-userdebug
    mka bacon

Output: `out/target/product/lt02wifi/`.
