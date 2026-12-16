# LineageOS for the Moto G Stylus 5G (2024)

An unofficial LineageOS 23.2 (Android 16) build for the Moto G Stylus 5G (2024), codename boston. It runs on a 5.10 kernel. It started from evoxdl's port, and the source is in my forks:

- [android_device_motorola_boston](https://github.com/roge-rm/android_device_motorola_boston) and [android_device_motorola_sm6450-common](https://github.com/roge-rm/android_device_motorola_sm6450-common)
- [android_kernel_motorola_sm6450](https://github.com/roge-rm/android_kernel_motorola_sm6450), [android_kernel_motorola_sm6450-modules](https://github.com/roge-rm/android_kernel_motorola_sm6450-modules) and [android_kernel_motorola_sm6450-devicetrees](https://github.com/roge-rm/android_kernel_motorola_sm6450-devicetrees)
- [proprietary_vendor_motorola_boston](https://github.com/roge-rm/proprietary_vendor_motorola_boston), [proprietary_vendor_motorola_sm6450-common](https://github.com/roge-rm/proprietary_vendor_motorola_sm6450-common) and [android_hardware_motorola](https://github.com/roge-rm/android_hardware_motorola)

Download the files from the [Releases](https://github.com/roge-rm/moto-stylus-2024-lineage/releases).

## What works

Tested on my own phone, an XT2419-1 in Canada.

| Feature | Status |
|---|---|
| Calls, SMS, VoLTE and Wi-Fi calling | Works |
| LTE data | Works |
| Wi-Fi and Bluetooth, including Bluetooth audio | Works |
| NFC | Works |
| Back, front and wide cameras, flash | Works (the wide camera works in Aperture and some GCam builds) |
| Fingerprint and PIN | Works |
| Speaker, earpiece, mic, recording and headphones | Works |
| FM radio | Works |
| Sensors | Works |
| 60, 90 and 120 Hz | Works |
| Charging and sleep | Works, about 0.3% an hour overnight with the screen off |
| Encryption | Works |
| Updates (the Updater downloads them, or Local update) | Works |
| Stylus: drawing, pen pulled out, palm rejection | Works |
| Stylus as a pen in apps (Sketchbook's Pen Mode) | Works |
| Earpiece volume and call mic level (Settings, Sound, Call audio) | Works |
| Play Integrity | Fails (unlocked bootloader). Google sign-in and the Play Store work |

Let me know what works and what doesn't by opening an issue here.

## What it runs on

- The Moto G Stylus 5G (2024), XT2419-1, with the bootloader unlocked.
- Motorola's stock Android 15 firmware V1UBS35H.97-24-22. If your phone is on an older one, update it first. The build carries most of the -22 radio firmware, but not the modem partition, which also holds the camera and GPU firmware. Install step 6 copies it to the other slot.

## What to download

From the latest Release:

- `lineage-VERSION-UNOFFICIAL-boston-signed.zip`, the ROM.
- `boot.img`, `vendor_boot.img`, `dtbo.img`, `recovery.img` and `vbmeta.img`, for the first install.
- `SHA256SUMS`, to check the files.
- Google apps are not included. I use MindTheGapps 16.0.0 arm64.

## Install

The install erases everything on the phone. Copy off what you want to keep first. You need Google's platform-tools (adb and fastboot).

1. Charge the phone to at least half, and start it in fastboot mode (`adb reboot bootloader`). Check `fastboot getvar current-slot` says `a`.
2. Write our recovery to slot b and start it:
   ```sh
   fastboot flash boot_b boot.img
   fastboot flash vendor_boot_b vendor_boot.img
   fastboot flash dtbo_b dtbo.img
   fastboot flash recovery_b recovery.img
   fastboot flash vbmeta_b vbmeta.img
   fastboot set_active b
   fastboot reboot recovery
   ```
3. In recovery, pick Factory reset, then Format data / factory reset.
4. Pick Apply update, Apply from ADB, then run `adb sideload lineage-VERSION-UNOFFICIAL-boston-signed.zip`. The computer may stop at 47%; check the phone says it installed.
5. When it asks to reboot to recovery to install add-ons, pick Yes. The phone is now on slot a.
6. Copy slot a's firmware to slot b: pick Apply update, Apply from ADB and sideload LineageOS's [copy-partitions-20220613-signed.zip](https://mirrorbits.lineageos.org/tools/copy-partitions-20220613-signed.zip) (sha256 `92f03b54dc029e9ca2d68858c14b649974838d73fdb006f9a07a503f2eddd2cd`). Answer Yes to "Install anyway?". Only do this here, while recovery runs on slot a. Without it, slot b keeps whatever modem firmware it had, and after your next update the cameras can stay black and video can stutter.
7. To add Google apps, pick Apply update, Apply from ADB again and sideload the MindTheGapps zip. Answer Yes when it says the signature check failed.
8. Reboot system now. The first start takes a few minutes.

## Updates

Settings, System, Updates finds new builds from here and downloads them. You can also copy the ROM zip to the phone and use the menu's Local update. Updates keep your apps and data, and install to the other slot.

If the two slots have different modem firmware, the phone shows a "Firmware differs between slots" notification after it starts. Copy the firmware across as in install step 6, from recovery on the slot that works.

## Root

The kernel has [KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) v3.4.2 and SUSFS v2.3.0 built in, from 23.2-20261216b. Root does nothing until you install the manager, [KernelSU_Next_v3.4.2_33355-release.apk](https://github.com/KernelSU-Next/KernelSU-Next/releases/download/v3.4.2/KernelSU_Next_v3.4.2_33355-release.apk). It should show the kernel as working. Updates keep root, with no extra step.

KernelSU-Next 3.x mounts nothing from a module's `system/` folder without a metamodule, so install one first. I use meta-magic_mount-rs and leave its `umount` setting off. SUSFS needs its module (sidex15's susfs4ksu-module); leave the manager's SUSFS LKM autoload off, as SUSFS is in the kernel. KernelSU has no Zygisk of its own, so if your modules need it, install Zygisk Next.

Apps a module installs, and your launcher, need Umount modules turned off: in the manager, Superuser, the app, Umount modules off. Otherwise the app can't read the module's files, and a launcher shows the package name with no icon.

## Moving from Magisk

1. Copy `/data/adb` off the phone as root, so you can get your modules and their settings back.
2. In Magisk, Uninstall, Complete uninstall. It restores the stock boot and reboots.
3. Update to 23.2-20261216b or later with Local update, and reboot. Don't press Magisk's inactive slot button.
4. Install the manager, then a metamodule, then the SUSFS module, then Zygisk Next if your modules need it, as above.
5. Install your modules again. For the apps they install and for your launcher, turn off Umount modules in the manager.
6. Give root to the apps that had it. Apps without a grant don't see root.

The other slot keeps its old build, without root after the uninstall, until your next update.

Still on Magisk with an older build? `tools/fix-magisk-boot-footer.sh` fixes the AVB footer of a Magisk-patched boot.img, which Magisk 31.1 breaks and the bootloader then refuses with "Preflash validation failed". Run it with `avbtool.py` from AOSP's external/avb:
```sh
AVBTOOL=path/to/avbtool.py tools/fix-magisk-boot-footer.sh boot.img magisk_patched-XXXX.img magisk_fixed.img
```

## Go back to stock

Flash Motorola's V1UBS35H.97-24-22 factory package with the commands in its `flashfile.xml`.

## Problems

Open an issue here. Say which Release you installed, whether it was the first install or an update and what step it was at.

## Licence

The scripts here are Apache-2.0. LineageOS, Android and the kernel have their own licences.
