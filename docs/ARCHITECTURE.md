# Architecture

## Overview
Windows 11 hosts Ubuntu on WSL2. WSLg provides the existing X11/Wayland integration (display :0). UeX runs a separate XFCE session on TigerVNC (prototype display :2, TCP 5902), with the viewer displayed via WSLg.

```text
Windows
  WSL2 / Ubuntu
    WSLg (:0) -> VNC viewer
                    | localhost TCP 5902
    private mount namespace -> Xtigervnc (:2) -> XFCE
```

## Isolation
The WSLg socket directory may be a read-only bind mount. A previous shared-mount workaround produced a circular X0 symlink and broke WSLg. Do not modify or replace its original socket. The tested alternative uses a private mount namespace (unshare --mount --propagation private) and a tmpfs with mode 1777 over /tmp/.X11-unix inside that namespace only. Start the VNC server and XFCE as the ordinary user, not root. The viewer remains outside that namespace. Mount isolation does not imply network or security sandbox isolation.

## Session environment
The prototype uses a dedicated dbus-run-session, XDG_SESSION_TYPE=x11, GDK_BACKEND=x11, QT_QPA_PLATFORM=xcb and removes inherited WAYLAND_DISPLAY/WAYLAND_SOCKET. Some user-systemd-activated services can still inherit the WSLg environment; notification isolation is unresolved. Avoid changing the global user environment as a shortcut.

## Lifecycle design (planned)
A narrowly scoped privileged helper prepares the namespace; the ordinary user launches the desktop. Track owned sessions, prevent duplicate launches, use runtime state with appropriate permissions, and verify ownership before stopping processes. Do not shut down all WSL distributions. Avoid passwordless broad sudo grants.

## Graphics and audio
The prototype demonstrated Intel and NVIDIA D3D12-backed OpenGL in WSLg when explicitly selected. VNC used llvmpipe. No GPU acceleration inside VNC is claimed. The WSLg PulseAudio endpoint was reachable; playback remains to be tested.

## Security
Bind VNC to localhost; require authentication; keep password files private and outside version control. VncAuth alone does not encrypt traffic. No remote exposure by default. Windows shortcut integration must preserve normal privilege boundaries.
