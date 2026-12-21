# GSI tutorial for first-time users

Scripts by Martheus (@czmtheus).

## 1. Understand what you are doing

A GSI is a generic Android system image. Your phone keeps its own vendor, kernel and drivers. Only the system part changes.

That is why some things can break: fingerprint, VoLTE, camera, brightness, audio. It depends on how well the GSI talks to your vendor.

DSU is the safe test. It runs a guest system without replacing your ROM. If you only want to try, use DSU first.

This guide is for permanent flashing. It wipes your phone.

## 2. Check before anything

- Bootloader unlocked
- Treble support (most Android 9+ phones)
- A/B or A-only — pick the right GSI type
- Architecture — usually arm64
- Security patch of the GSI should not be much older than your stock ROM
- Backup done
- Stock ROM downloaded and ready, in case you need to go back
- Battery above 60%

If you cannot flash stock back, do not start.

## 3. Prepare PC

1. Download Platform-Tools from Google.
2. Extract it. Copy-paste the entire Platform-Tools folder contents into the script folder, and again into your slot folder (A / B / Legacy). Every script needs `adb.exe` and `fastboot.exe` next to it. Do not copy only one file — copy everything.
3. Install USB drivers for your phone.
4. The image can be any GSI or custom ROM system image — Pixel, LineageOS, NothingOS, HyperOS, any Treble GSI that matches your phone. Whatever its original name is, rename it to `system.img` and put it in the `images` folder.

## 4. Prepare phone

1. Enable Developer Options and USB debugging.
2. Connect cable, accept the prompt on phone.
3. Check: `adb devices` should list your phone.
4. Reboot to bootloader: `adb reboot bootloader`
5. Check: `fastboot devices` should list your phone.

If fastboot shows nothing, it is a driver problem. Fix that first.

## 5. Find your slot

Run `1st, Detect Current Slot.bat`.

- Slot A → use folder `if current slot is A`
- Slot B → use folder `if current slot is B`
- No slot → use folder `Legacy (No Slot)`

Wrong slot folder = phone will not boot.

## 6. Flash, in order

Run each script, wait for it to finish, then next.

1. **Disable VBMETA** — flashes blank vbmeta with verification off, so the phone accepts the GSI.
2. **Reboot to FastbootD** — logical partitions can only be changed in fastbootd, not bootloader fastboot.
3. **Erase System and Trash** — erases system and deletes product/system_ext and similar partitions to make space. This is the scary step. There is no undo except stock ROM.
4. **Flash the system** — writes your `system.img`.
5. **Ensure Active Slot** — makes sure the slot you flashed is the one that boots.
6. **Reboot Recovery and Format** — format data in recovery. Skip this and you will likely bootloop.

First boot takes 3–10 minutes. Wait. Do not force restart early.

## 7. After boot, test in this order

1. SIM signal and mobile data
2. Incoming call (VoLTE is the usual failure)
3. Fingerprint
4. Camera, flashlight, brightness
5. Wi-Fi, Bluetooth, audio
6. Charging

Write down what works and what does not. That list helps if you ask for help.

## 8. If it does not boot

- Stuck on logo 10+ minutes → back to recovery, format data once more.
- Still stuck → flash stock ROM. Do not keep flashing random vbmeta files.
- Common causes: wrong slot, A-only GSI on A/B phone (or reverse), old security patch, skipped vbmeta step, skipped format.

## 9. Going back to stock

Flash your full stock firmware the official way for your brand. After that, relock bootloader only if you are fully stock and you are sure. Never relock with mixed or modified partitions — that can brick the phone.

## Rules I follow

- One change at a time.
- Screenshot errors before closing them.
- Never run a script I have not read.
- Stock ROM ready before first flash, always.

## Tested devices

Tecno Pova 6 Pro, Redmi 12 5G, Redmi 13 5G, Poco M5, Samsung Galaxy A34 5G, and many more.
