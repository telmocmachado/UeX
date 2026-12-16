# Ubuntu compatibility validation

Date: 2026-12-16
Build: 0.1.0-dev (main)

## Environment

Ubuntu 26.04 LTS, WSL2 kernel 6.18.58.1, XFCE, TigerVNC, Chrome 159.0.8154.58. Intel Core i7-1185G7, Intel Iris Xe and NVIDIA GeForce MX450.

## Results

Earlier testing established installation with dependency corrections, window and fullscreen modes, stop/restart, session diagnostics, WSLg preservation and Windows shortcut creation. The main Ubuntu installation retained its existing XFCE theme and wallpaper.

All ten supplementary manual checks were accepted:
- Audio playback.
- Video playback at 480p, 720p, 1080p and 1440p: smooth.
- Video playback at 2160p: minor stuttering accepted.
- Microphone capture in Chrome via Google Translate.
- Clipboard transfer in both directions between Windows and Ubuntu.
- XFCE notifications: visible notification confirmed with notify-send.

Native WSLg OpenGL acceleration was previously observed on both Intel and NVIDIA adapters. This does not establish hardware acceleration inside the TigerVNC session.

## Known limitations

- BUG-003: automatic shortcut removal failed in earlier testing.
- BUG-004: WSL_DISTRO_NAME unavailable inside the isolated graphical session.
- BUG-005: invisible mouse cursor; viewer reconnection and DotWhenNoCursor did not resolve it; restarting the Ubuntu distribution restored the cursor. Root cause unresolved.
- BUG-006: XFCE notification daemon reports unsupported Wayland layer-shell during startup, with systemd service timeout. A notification was nevertheless displayed successfully in the UeX session. Root cause unresolved.
- GPU-001: optional hardware acceleration inside UeX remains future work.
- Video assessments were qualitative, not controlled benchmarks.
- A fresh installation of the consolidated alpha build remains to be tested.

These results document manual tests on one system. They do not certify general compatibility, security or release readiness.
