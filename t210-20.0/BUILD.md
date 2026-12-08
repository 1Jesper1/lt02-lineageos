# Building LineageOS 20 for the SM-T210 (lt02wifi)

These steps have **not** been run from a fresh sync. Please report gaps.

## 1. Sources
    mkdir -p ~/android/lineage20 && cd ~/android/lineage20
    repo init -u https://github.com/LineageOS/android.git -b lineage-20.0 --git-lfs
    mkdir -p .repo/local_manifests
    cp <this folder>/local_manifest.xml .repo/local_manifests/lt02wifi.xml
    repo sync -c

## 2. Patches to LineageOS projects
Set `P` to the `patches` folder here.

    git -C frameworks/av am $P/frameworks-av/*.patch
    git -C frameworks/native am $P/frameworks-native/*.patch
    git -C hardware/interfaces am $P/hardware-interfaces/*.patch
    git -C packages/providers/MediaProvider am $P/MediaProvider/*.patch

## 3. Proprietary files
See `vendor/README.md`.

## 4. Build
    source build/envsetup.sh
    lunch lineage_lt02wifi-userdebug
    m bacon
