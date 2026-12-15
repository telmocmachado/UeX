# Troubleshooting

## Collect diagnostics
Run these commands inside Ubuntu, not Windows PowerShell:
```bash
echo "$DISPLAY"
findmnt /tmp/.X11-unix
ls -la /tmp/.X11-unix /mnt/wslg/.X11-unix
DISPLAY=:0 xdpyinfo | head -10
tigervncserver -list
pgrep -a xfce4-session
systemctl --user status xfce4-notifyd.service --no-pager
```

## Viewer cannot open display :0
Check that X0 is a real socket, not a circular symlink. Do not create or replace links in the original WSLg socket directory. In the observed prototype, stopping VNC and restarting WSL restored X0. Save work first: running wsl --shutdown from Windows PowerShell stops all distributions, including Kali. Prefer targeted recovery where possible.

## Notification daemon fails with wlr-layer-shell
Observed when the XFCE notification service selected WSLg Wayland. Inspect the user service and its environment; a permanent fix is not yet validated. Do not disable Wayland globally.

## Duplicate panels or frozen viewer
Check session ownership and display before stopping anything. Close the affected viewer and reconnect before considering server restart. Do not indiscriminately kill all XFCE processes. A running VNC PID alone does not prove the desktop is responsive.

## Graphics
llvmpipe indicates CPU rendering. Test WSLg separately from VNC. Do not install Linux NVIDIA kernel drivers solely to enable WSL GPU access.

## Reports
Remove credentials, personal data, institutional paths, hostnames and private logs before sharing diagnostics.
