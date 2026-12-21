# GSI tutorial — first time

Credit: Martheus

## How to check your slot

3 easy ways:

1. Run `0-Check-Your-Slot.bat`. It tells A, B, or No-Slot.
2. In bootloader: `fastboot getvar current-slot`
3. In phone terminal/Termux: `getprop ro.boot.slot_suffix` — `_a` means Slot A, `_b` means Slot B.

## Which folder to choose

- Result A / `_a` → `Slot-A` folder
- Result B / `_b` → `Slot-B` folder
- No slot / empty / error → `No-Slot` folder

Never guess. Check first, then choose. Wrong folder = phone will not boot.

## Everything check before flashing

- Slot checked
- Bootloader unlocked: `fastboot getvar unlocked` should say yes
- Image matches phone: arm64, A/B or A-only
- Image renamed to `system.img`, inside `images` folder
- Platform-Tools files copied in script folder and slot folder
- Backup done, stock ROM ready, battery above 60%

## What is GSI?

GSI is a ready-made Android system. You flash it on your phone and your phone runs that system. Your kernel and drivers stay from stock, only system changes.

So sometimes fingerprint, VoLTE or camera can break. That is normal in GSI. It depends on your phone.

DSU is only for testing. This guide is permanent flashing. Phone will be wiped.

## Before you start

Check these first:

- Bootloader unlocked
- Backup done
- Battery above 60%
- Stock ROM downloaded and ready
- You know how to go back to stock

If you don't know how to flash stock, learn that first. Don't start GSI.

Pick right image for your phone: arm64, A/B or A-only, whatever your phone needs. Image can be any GSI / custom ROM — Pixel, LineageOS, NothingOS, HyperOS, anything that matches.

## Prepare PC

1. Download Platform-Tools from Google and extract it.
2. Open Platform-Tools folder, select all files, copy.
3. Paste in script folder.
4. Paste again inside your slot folder.

Why? Scripts look for adb and fastboot in same folder. If files are not there, script will say fastboot not found.

5. Rename your image to `system.img` and put it in `images` folder.

## Prepare phone

1. Turn on Developer Options and USB debugging.
2. Connect phone to PC. Allow prompt on phone.
3. Open CMD in script folder. Type `adb devices`. Your phone should show.
4. Type `adb reboot bootloader`.
5. Type `fastboot devices`. Your phone should show again.

If fastboot shows nothing, it is a driver problem. Fix driver first, then continue.

## Find your slot

Run `0-Check-Your-Slot.bat`.

- Slot A → open folder `Slot-A`
- Slot B → open folder `Slot-B`
- No slot → open folder `No-Slot`

Use only your slot folder. Wrong folder means phone will not boot.

## Flash

Run scripts in order. Wait for one to finish, then run next.

1. Disable VBMETA — phone will accept new system.
2. Reboot to FastbootD — phone restarts in fastbootd mode.
3. Erase System and Trash — old system deleted, space made for new one.
4. Flash the system — your `system.img` gets flashed.
5. Ensure Active Slot — correct slot set for booting.
6. Reboot Recovery and Format — phone opens recovery. Format data there.

Format is important. If you skip format, phone will stuck on logo.

After format, reboot. First boot takes 5-10 minutes. Wait, don't force restart.

## After boot, check

- Signal and mobile data
- Incoming call
- Fingerprint
- Camera and flashlight
- Wi-Fi, Bluetooth, sound
- Charging

## If it does not boot

Wait full 10 minutes first.

Still stuck? Go to recovery and format data one more time.

Still stuck? Flash stock ROM. Don't flash random vbmeta or random files, that makes it worse.

Common mistakes: wrong slot, wrong GSI type, very old security patch image, format skipped, Platform-Tools files not copied.

## Go back to stock

Flash full stock firmware in official way for your brand.

Relock bootloader only when phone is fully stock. Never relock with GSI or mixed partitions. Phone can brick.

## Tested devices

Tecno Pova 6 Pro, Redmi 12 5G, Redmi 13 5G, Poco M5, Samsung Galaxy A34 5G, and many more.

Made by Tony (Sahil).
