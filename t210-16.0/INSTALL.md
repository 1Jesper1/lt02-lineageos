# LineageOS 16.0 Beta 1 for Galaxy Tab 3 7.0 Wi-Fi (SM-T210): tester instructions

For the **SM-T210**. The **T210R is experimental** (untested; have T210R stock firmware ready).
**T2105 (Kids), T211 and T215 are untested: do not flash them.**
You do this at your own risk. A first install erases all your data.

**How far this is tested:** these steps were run with this build on one T210 that already ran LineageOS,
with a data wipe, and it booted. **Not tested:** starting from stock Samsung firmware, the Windows
driver step on a fresh PC, and installing Google apps with these steps.

## Files
| File | md5 |
|---|---|
| lineage-16.0-20261130-UNOFFICIAL-lt02wifi.zip | 4d6e6835c7969cdd9acfea80bfe8c9e0 |
| recovery.img | fc59f2aabcfa9196ec1739c2e372e75e |
| Optional: MindTheGapps-9.0.0-arm-20230922_081043.zip (download it yourself) | 1db89a21a08bd90b20a324e24af68639 |

Before you start, check that your downloads are complete. On Windows, run this for each file and
compare the result with the table:

    Get-FileHash -Algorithm MD5 <file>

You also need a PC with `adb` (Android platform-tools), the Samsung USB driver,
a data USB cable and [Heimdall](https://github.com/Benjamin-Dobell/Heimdall).
Charge the tablet to at least 60 % first.

## Rules
- Never flash the bootloader or PIT, and never tick "repartition".
- Copy off everything you want to keep.
- Have the stock firmware for your exact model ready, in case you want to go back.

## 1. Flash the recovery
1. Turn the tablet off.
2. Hold **Volume Down + Home + Power**, then press Volume Up to confirm Download mode.
3. Connect USB. **Windows, first time only:** Heimdall needs a different USB driver. Run
   [Zadig](https://zadig.akeo.ie) (also in the Heimdall Suite `Drivers` folder), choose
   **Options > List All Devices**, pick the tablet (`SAMSUNG USB` or `Gadget Serial`, USB ID
   `04E8 685D`; check the ID so you do not change another device), select **WinUSB** and click
   **Replace Driver**. (This replaces Samsung's Download mode driver; Odin needs it restored.)
4. Run:

        heimdall flash --RECOVERY recovery.img --no-reboot

5. When it says `RECOVERY upload successful`, **the tablet stays on the Download screen**. That is
   expected (`--no-reboot`). `libusbx ... no longer connected` lines about another USB ID are harmless.
6. Unplug USB. Hold **Power + Volume Down** until the screen goes black.
7. Immediately switch to **Volume Up + Home + Power** and hold until recovery appears.
   If Android starts first, the stock system may put its own recovery back: repeat from step 1.

## 2. Install
1. In recovery: **Wipe data / factory reset** (first install only).
2. **Apply update > Apply from ADB**.
3. Plug USB back in. `adb devices` should show `sideload`. Then:

        adb sideload lineage-16.0-20261130-UNOFFICIAL-lt02wifi.zip

   It takes several minutes. `Total xfer: 1.00x` means the file was sent; check that the tablet
   shows no error.
4. Google apps (optional): before the first boot, choose **Apply from ADB** again and
   sideload the MindTheGapps zip.
5. **Reboot system now**. The first boot takes several minutes. Keep the tablet connected to a charger
   or PC until the home screen shows: it can cut out under load on battery.

Once this ROM is installed, `adb reboot recovery` and `adb reboot download` work (USB debugging on).
For a first install use the buttons.

`/data` uses f2fs. Use the recovery above: older TWRP builds cannot handle f2fs.
If the tablet stops at "Encryption unsuccessful", go back to recovery and wipe data again.

## Updating later
For future betas: skip the wipe and do steps 2.2, 2.3 and 2.5. Google apps already installed are kept.
(Updating this way is untested.)

## Known problems
- May power off under heavy CPU load on battery.
- Camera: low video resolution and frame rate, slow full-size photo, can stall under load.
- Do not play 1080p video.
- Light sensor and USB host do not work.
- Reduced security: SELinux is permissive and the build is signed with the public Android test keys.
  Do not use it with important accounts.
- T210R: the IR blaster is not expected to work.
- Do not charge unattended (the temperature cut-off is barely tested).
- With Google apps: no swipe typing, and current apps are slow with 1 GB RAM.

## Reporting a problem
Send: model number, what you did, what happened, and a log. To get a log, finish setup, tap
**Build number** seven times, turn on **Android debugging**, accept the prompt on the tablet, then:

    adb logcat -d > logcat.txt

Logs can contain personal data (account and Wi-Fi names). Look through them before sending.
