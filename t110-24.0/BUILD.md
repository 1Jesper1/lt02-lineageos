# Building

> **A build from a fresh sync has never been tried.** Please report gaps.

## Host
- Linux (we use Ubuntu 20.04 in WSL2). Soong needs more than 24 GB: we run with 40 GB RAM + 32 GB swap.
- Disk: about 225 GB (estimate: sources and output).
- `/usr/bin/xz` (the kernel build uses the host xz).

## 1. Sync
    mkdir lineage24 && cd lineage24
    repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
    cp <this folder>/pinned.xml .repo/manifests/goya-pinned.xml
    repo init -m goya-pinned.xml
    repo sync -c

## 2. Toolchains not in the 24.0 manifest
The kernel does not boot when built with the Android 17 clang. Copy these from a `lineage-20.0`
tree into the same paths:
- `prebuilts/clang/host/linux-x86/clang-r450784d`
- `prebuilts/gcc/linux-x86/arm/arm-linux-androideabi-4.9`

## 3. Add our changes
    mkdir -p .repo/local_manifests
    cp <this folder>/local_manifest.xml .repo/local_manifests/goyawifi.xml
    repo sync -c
    <this folder>/../apply-patches.sh <this folder> <path to lineage24>

The manifest brings in the kernel, device tree and pxa-common. The script applies the patches to
the other LineageOS projects.

## 4. Firmware
Create `vendor/samsung/goyawifi` as described in `vendor/README.md`.

## 5. Bundled apps

F-Droid, NewPipe, Aurora Store and VLC are part of the ROM. Their APKs are not stored in git.
Download them (checksums are verified) before building:

```sh
device/samsung/goyawifi/apps/fetch.sh
```

## 6. Build
    export OUT_DIR=out-goya     # or leave unset
    source build/envsetup.sh
    lunch lineage_goyawifi-cp2a-userdebug
    m -k -j8 bacon

Output in `$OUT_DIR/target/product/goyawifi/`: the ROM zip, `boot.img`, `recovery.img`.
