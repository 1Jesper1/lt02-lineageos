# LineageOS for the Galaxy Tab 3 7.0 (SM-T210) and Tab 3 Lite 7.0 (SM-T110)

Unofficial and experimental, on a Linux 4.19 kernel. Build and install at your own risk.

| Folder | Tablet | Android | Branch | Released tag |
|---|---|---|---|---|
| t210-16.0 | SM-T210 (lt02wifi) | 9 | lineage-16.0 | t210-16.0-beta1 |
| t210-20.0 | SM-T210 (lt02wifi) | 13 | lineage-20.0 | t210-20.0-beta1 |
| t210-24.0 | SM-T210 (lt02wifi) | 17 | lineage-24.0 | t210-24.0-beta1 |
| t110-24.0 | SM-T110 (goyawifi) | 17 | goyawifi-24.0 | t110-24.0-beta1 |

Branches and tags have the same names in all three source repositories:

- [Kernel](https://github.com/1Jesper1/android_kernel_samsung_lt02wifi_goyawifi)
- [Device trees](https://github.com/1Jesper1/android_device_samsung_lt02wifi_goyawifi) (both tablets)
- [pxa-common HALs](https://github.com/1Jesper1/android_hardware_marvell_pxa-common)

Each folder here has the build and install notes, the local manifest, patches to LineageOS
projects and the list of proprietary files. The proprietary files are not included.

Based on the work of [samsung-goya](https://github.com/samsung-goya). Kernel changes are GPL-2.0;
other changes carry the licence of the project they change. Patches by other authors keep their names.
