# first-time-gsi

Flash any GSI / custom ROM on your phone. Simple scripts, no typing fastboot commands.

Credit: Martheus

Video: https://youtu.be/__MrQOSnkiA
Full guide: [GUIDE.md](GUIDE.md)

## Check slot

Run `0-Check-Your-Slot.bat`, or `fastboot getvar current-slot`, or in Termux `getprop ro.boot.slot_suffix`.
`_a` = Slot-A folder. `_b` = Slot-B folder. No slot = No-Slot folder. Never guess.

## First, understand this

- Bootloader must be unlocked.
- Your phone will be wiped. Back up first.
- Keep stock ROM ready. If anything goes wrong, you go back to stock.
- This is permanent flashing, not DSU test.

## You need

- Windows PC
- Platform-Tools (adb + fastboot)
- USB driver for your phone
- Any GSI / custom ROM image. Pixel, LineageOS, NothingOS, HyperOS — any image that matches your phone.

## Steps

1. Reboot phone to bootloader. Run `0-Check-Your-Slot.bat`. Open your slot folder — Slot-A, Slot-B, or No-Slot.
2. Rename your image to `system.img`. Put it in the `images` folder.
3. Open Platform-Tools folder. Select everything inside, copy it. Paste in script folder and again inside your slot folder.
4. Run scripts one by one: 1, 2, 3, 4, 5, 6.
5. Last script opens recovery. Format data there.
6. Reboot. First boot takes time, wait 5-10 minutes.

## If phone does not boot

Do not keep flashing random files. Flash stock ROM first.

Most common reasons: wrong slot folder, wrong GSI type, old security patch, format data skipped.

## Tested devices

- Tecno Pova 6 Pro
- Redmi 12 5G
- Redmi 13 5G
- Poco M5
- Samsung Galaxy A34 5G
- and many more

Made by Tony (Sahil).
