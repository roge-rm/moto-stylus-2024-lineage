# Changelog

Newest first. Each entry is a Release.

<!-- new entries go here -->

## 23.2-20261216b (2026-12-16)

- KernelSU-Next v3.4.2 and SUSFS v2.3.0 are built into the kernel and replace Magisk. Install the manager to get root. If you are on Magisk, see "Moving from Magisk" in the README first.
- Security patch 2026-12-01.
- Chromium WebView 159.0.8154.80.
- CA certificate updates (the Chunghwa and NetLock CAs are removed).
- Translation updates.

## 23.2-20261207a (2026-12-07)

- LineageOS December security fixes (frameworks, media, NFC, cell broadcast, MediaProvider, Telephony). The security patch date still says 2026-11-01, as LineageOS hasn't changed it yet.
- Chromium WebView 158.0.8127.92.
- Settings, Sound, Call audio: earpiece volume up to +10 dB and call mic level from -9 to +6 dB.
- The phone warns after it starts if the two slots have different modem firmware, which leaves the cameras black and video stuttering. The install steps now copy it across (step 6).
- Already installed? While your cameras work, reboot to recovery and sideload copy-partitions (install step 6) once before this update. It copies the running slot to the other one, and the update then replaces everything there but the modem firmware.
- Magisk's Install to inactive slot works once you're on this build. Coming from 20261127b or d, patch boot.img by hand one last time.

## 23.2-20261127d (2026-11-27, test build)

- Apps see the pen as a pen, so Sketchbook's Pen Mode works: the pen draws and fingers pan and zoom.
- Quick pen taps leave a mark.
- The Updater checks this repo for new builds (Settings, System, Updates). From 23.2-20261127b, install this one with Local update.

## 23.2-20261127b (2026-11-27)

- LineageOS 23.2, Android 16, security patch 2026-11-01.
- Needs Motorola stock V1UBS35H.97-24-22 to install.
- Kernel 5.10.272.
- Signed with my own keys.
- Palm rejection: palms are labelled per contact, so a pen stroke next to a palm isn't cancelled.
- The screen no longer flickers between 60 and 120 Hz (SurfaceFlinger idle timer off).
- Stylus mode turns on by itself when the pen is pulled out.
- Known: apps see the stylus as a finger, so Sketchbook's Pen Mode doesn't work yet.
