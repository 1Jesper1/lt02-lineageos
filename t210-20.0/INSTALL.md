# LineageOS 20 (Android 13) Beta 1 for Galaxy Tab 3 7.0 Wi-Fi (SM-T210): tester instructions

Beta 1 was installed and boots on one SM-T210. The recovery was written there with `dd`, so the Heimdall
step below is **untested**. Known problem: green/cyan stripes in some video previews in Gallery.

For the **SM-T210 only**. T210R, T2105, T211 and T215 are untested: do not flash them.
You do this at your own risk. **The install erases all your data.**

## Files
| File | md5 |
|---|---|
| lineage-20.0-20261204-UNOFFICIAL-beta1-lt02wifi.zip | d7307e17e8a504d11cab6dc2fed73e9d |
| recovery.img | 8c7e70e15b602a0db2e41a15aff7e0e8 |

Check downloads on Windows:

    Get-FileHash -Algorithm MD5 <file>

You need a PC with `adb`, the Samsung USB driver, a data USB cable and
[Heimdall](https://github.com/Benjamin-Dobell/Heimdall).
**Charge to at least 60 % and keep the cable connected during the install and first boot.**

## Rules
- Never flash the bootloader or PIT, never tick "repartition".
- Copy off everything you want to keep.
- Have the stock firmware for the SM-T210 ready.

## 1. Flash the recovery
1. Turn the tablet off.
2. Hold **Volume Down + Home + Power**, press Volume Up to confirm Download mode.
3. Connect USB. Windows, first time only: use [Zadig](https://zadig.akeo.ie) to give the
   Download mode device (USB ID `04E8 685D`) the **WinUSB** driver.
4. `heimdall flash --RECOVERY recovery.img --no-reboot`
5. The tablet stays on the Download screen. Unplug, hold **Power + Volume Down** until black,
   then immediately **Volume Up + Home + Power** until recovery appears.

## 2. Install
1. In recovery: **Factory reset > Format data**.
2. **Apply update > Apply from ADB**, then `adb sideload <the beta zip>`.
3. **Reboot system now**. The first boot takes several minutes.

If the tablet keeps starting recovery, choose "Reboot system now" once more and report it.

## Going back
Flash stock firmware, or the LineageOS 16.0 release (needs another data format).

## Known issues
- SELinux is permissive. This is a beta for testing, not for sensitive data.
- Camera: video recording is slow; app crashes were seen when switching modes (fix in this build, untested).
- Video preview pictures in the Gallery can show vertical stripes (the recordings are fine).
- 720p video drops frames. Some visual effects are missing (GPU shader limit).
- Bluetooth: no LE (the chip is Bluetooth 3.0). Music over Bluetooth (A2DP) is new and untested.
- No USB OTG. Sleep/suspend and battery life are not verified.
- No Google apps included.

## Reporting a problem
Say your model, what you did, and attach `adb logcat -b all -d > log.txt` (run it soon after the
problem: the log buffer is small).
