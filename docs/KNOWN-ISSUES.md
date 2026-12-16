# Known issues — 0.3.0-alpha

| ID | Description | Status / workaround |
| --- | --- | --- |
| BUG-001 | Missing tigervnc-tools | Fixed in installer |
| BUG-002 | Missing essential XFCE applications | Fixed in installer |
| BUG-003 | Windows shortcut removal fails | Open; remove matching shortcuts manually |
| BUG-004 | WSL_DISTRO_NAME lost in graphical session | Open; use original WSL terminal for shortcuts |
| BUG-005 | Invisible cursor | Open; terminating and restarting the affected distro restored it in testing |
| BUG-006 | XFCE notification daemon Wayland layer-shell error at startup | Open; notifications nevertheless displayed in Ubuntu |
| AUDIO-001 | Command-line recording test failed | Open; browser microphone capture passed |
| GPU-001 | Software rendering in TigerVNC | Future optional hardware acceleration investigation |
| MULTI-001 | Fixed display :2 and port 5902 | Use one UeX session at a time |

Manual validation was performed on one computer. The combined alpha installer still needs fresh-install and uninstall regression tests. No general security or compatibility certification is implied.
