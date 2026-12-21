# GSI for first-time users

Simple batch scripts to flash a GSI on Windows. No need to type fastboot commands one by one.

Original scripts by Martheus (@czmtheus on YouTube). I just put them on GitHub with a clearer guide so first-time users don't get lost.

Video: https://youtu.be/__MrQOSnkiA

## Before you start — read this

- Bootloader must be unlocked. If it's locked, stop here.
- Back up everything. This wipes your phone.
- Charge above 60%.
- Know how to flash your stock ROM back. If you don't, learn that first.
- Check your phone supports Treble / dynamic partitions and pick a GSI that matches your architecture (usually arm64, A/B).
- This is a permanent flash, not DSU. DSU is safer for testing.

## What you need

- Windows PC
- Platform-Tools (adb + fastboot). Copy-paste the entire Platform-Tools folder contents into the script folder, and also into your slot folder (A / B / Legacy), so adb.exe and fastboot.exe are present everywhere the scripts run
- USB drivers for your phone
- Any GSI / custom ROM system image, renamed to `system.img`

## Steps

1. Copy-paste entire Platform-Tools contents here and into your slot folder. Put `system.img` inside the `images` folder.
2. Reboot phone to bootloader. Run `1st, Detect Current Slot.bat`.
3. Open the folder for your slot (A, B, or Legacy if no slot).
4. Run the scripts in order: 1, 2, 3, 4, 5, 6.
   - 1 disables vbmeta verification
   - 2 reboots to fastbootd
   - 3 erases system and deletes extra logical partitions to make space
   - 4 flashes your GSI
   - 5 makes sure the right slot is active
   - 6 reboots to recovery — format data there

## If it doesn't boot

Don't panic and don't keep flashing random files. Go back to stock ROM first, then check: wrong slot? wrong GSI type (A-only vs A/B)? security patch too old? vbmeta step skipped?

## Credit

Credit: Martheus


Full tutorial: [TUTORIAL.md](TUTORIAL.md)

## Tested devices

- Tecno Pova 6 Pro
- Redmi 12 5G
- Redmi 13 5G
- Poco M5
- Samsung Galaxy A34 5G
- and many more
