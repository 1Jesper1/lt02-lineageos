# LineageOS 24.0 (Android 17), unofficial early beta, Galaxy Tab 3 Lite 7.0 (SM-T110, goyawifi)

**Experimental.** Tried on one SM-T110 only. Installing from stock firmware has not been tried:
our test tablet came from TWRP and an earlier build.

Only for the **SM-T110**. Not for T111, T113, T116 or T210.
You do this at your own risk. A first install erases all your data.

Check downloads against `SHA256SUMS` (Windows: `Get-FileHash <file>`).

You need a PC with `adb`, the Samsung USB driver, a data USB cable and
[Heimdall](https://github.com/Benjamin-Dobell/Heimdall). Charge to at least 60 % first.

## Rules
- Never flash the bootloader or PIT, and never tick "repartition".
- Copy off everything you want to keep, and have the stock firmware for your tablet ready.

## 1. Flash the recovery
1. Turn the tablet off. Hold **Volume Down + Home + Power**, press Volume Up to confirm Download mode.
2. Connect USB. Windows, first time only: use [Zadig](https://zadig.akeo.ie), List All Devices,
   pick the tablet (USB ID `04E8 685D`), select **WinUSB**, **Replace Driver**.
3. `heimdall flash --RECOVERY recovery.img --no-reboot`
4. Unplug. Hold **Power + Volume Down** until the screen goes black, then at once
   **Volume Up + Home + Power** until recovery appears.

## 2. Install
1. **Factory reset > Format data**. This takes a few seconds.
2. **Advanced > Enable ADB**, then **Apply update > Apply from ADB**, and run
   `adb sideload <ROM zip>`. A signature warning can be accepted. Allow about 10 minutes.
3. **Reboot system now**. The first boot takes about 4 minutes; keep the charger connected.

The ROM zip does not replace the recovery: update it with step 1 above.
Format data does not physically purge old data (secure discard is switched off on this tablet,
it took minutes). Keep that in mind before giving a tablet away.

If it does not boot, return to stock firmware with Odin or Heimdall. If the recovery does not
start, TWRP for goyawifi (https://github.com/samsung-goya) is an alternative; for `adb` in it
see `docs/TWRP.md` in the source zip.

## State (tested on one SM-T110 with these files, 2026-12-05)
- Works: boot, touch, screen rotation, speaker, shared storage, taking photos, recording and
  playing video, Wi-Fi (loading web pages), Bluetooth finding devices, charging from a wall
  charger, Format data, reboot to recovery.
- Not verified: Bluetooth pairing and audio, suspend over long periods, headphone jack,
  microphone on its own, USB OTG.
- GPS works from beta 4 (tested on one SM-T110, 2026-12-18; no assisted GPS data, so a cold start takes a while).
- `adb reboot recovery` and `adb reboot download` work from beta 4 (the init patch in `patches/system/core`).
- SELinux is permissive and the build uses public test keys: do not use it with important accounts.
- No Google apps exist for this Android version on this CPU.

## Reporting a problem
Say what you did and what happened, and attach a log: tap **Build number** seven times, turn on
**USB debugging**, then `adb logcat -d > logcat.txt`. Logs can contain personal data; read them
before sending.
