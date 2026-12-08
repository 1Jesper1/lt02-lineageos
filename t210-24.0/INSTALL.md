# LineageOS 24.0 (Android 17), unofficial beta, Galaxy Tab 3 7.0 Wi-Fi (SM-T210)

**Experimental.** Installed and booted on one SM-T210 (2026-12-05). On that tablet the recovery was
written over USB from an earlier build: **flashing it with Heimdall and installing from stock
firmware have not been tried.** If you try it, please report how it went.

Only for the **SM-T210**. Not for T210R, T2105, T211, T215 or T110.
You do this at your own risk. A first install erases all your data.

Check downloads against `SHA256SUMS` (Windows: `Get-FileHash <file>`).

You need a PC with `adb`, the Samsung USB driver, a data USB cable and
[Heimdall](https://github.com/Benjamin-Dobell/Heimdall). Charge to at least 60 % first.

## Rules
- Never flash the bootloader or PIT, and never tick "repartition".
- Copy off everything you want to keep, and have the stock firmware for your model ready.

## 1. Flash the recovery
1. Turn the tablet off. Hold **Volume Down + Home + Power**, press Volume Up to confirm Download mode.
2. Connect USB. Windows, first time only: use [Zadig](https://zadig.akeo.ie), List All Devices,
   pick the tablet (USB ID `04E8 685D`), select **WinUSB**, **Replace Driver**.
3. `heimdall flash --RECOVERY recovery.img --no-reboot`
4. Unplug. Hold **Power + Volume Down** until the screen goes black, then at once
   **Volume Up + Home + Power** until recovery appears.

## 2. Install
1. **Factory reset > Format data** (needed when coming from any other system).
2. In the recovery tap **Enable ADB**, then **Apply update > Apply from ADB**, and run
   `adb sideload <ROM zip>`. A signature warning can be accepted. Allow about 10 minutes.
3. **Reboot system now**. The first boot takes about 5 minutes; keep the charger connected.

If it does not boot, return to stock firmware with Odin or Heimdall.

## State
Tested on one SM-T210:
- With these files: sideload install over the previous build without erasing, two reboots
  (about 2 minutes each) with no crash or "not responding" message in the first minutes.
- `recovery.img` is from the build just before (same apart from longer system timeouts); it did
  both sideload installs. With that build also: Format data, first boot,
  shared storage, Wi-Fi switches on, reboot to recovery.
- That earlier build showed "System UI isn't responding" once during a boot. These files give apps
  more time at start-up. If you see it, tap **Wait**.

Seen on the same tablet with earlier images, not rechecked with these files:
- Wi-Fi connects, the speaker works, rear camera works, 360p and 720p video play,
  accelerometer, compass and backlight work.
- Not working: front camera, Bluetooth audio, WebGL, split screen. Scrolling is janky.
  VP9 video showed a black picture.
- Reboots were seen from running out of memory, and from a video bug that has since been fixed.

Not verified: Bluetooth pairing, headphones, microphone, GPS position fix, suspend, USB OTG.

- SELinux is permissive and the build uses public test keys: do not use it with important accounts.
- **USB debugging is on by default and does not ask for permission**: anyone who can plug a cable
  into the tablet gets an `adb` shell. Turn it off in Developer options when you do not need it,
  and do not keep private data on this beta.
- No Google apps exist for this Android version on this CPU.

## Reporting a problem
Send model number, what you did, what happened, and a log: tap **Build number** seven times,
turn on **USB debugging**, then `adb logcat -d > logcat.txt`.
Logs can contain personal data (account and Wi-Fi names). Look through them before sending.

## Source code
See the [README](../README.md) of this repository.
