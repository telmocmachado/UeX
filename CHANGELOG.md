# Changelog

## Unreleased — 0.1.0-alpha (planned)

### Experimental milestones — December 2026
- XFCE desktop running under TigerVNC on Ubuntu 26.04.1 LTS / WSL2.
- Private mount namespace tested to isolate the VNC X11 socket directory from WSLg.
- Local VNC viewer connection demonstrated on display :2, port 5902.
- Optional VTA wallpaper and dark theme applied locally.
- Intel Iris Xe and NVIDIA MX450 hardware OpenGL rendering observed in WSLg; VNC rendering remained software-based.

### Open issues
- XFCE notification daemon may activate through the user systemd environment and select Wayland incorrectly.
- Automated installation, lifecycle management, Windows shortcuts and clean-install testing are outstanding.
- Audio endpoint discovery was demonstrated; playback and clipboard reliability still need validation.

No packaged release has been published.
