# Linux Mint compatibility validation

Date: 2026-12-16  
Build: 0.3.0-dev-mint  
Branch: experimental/linux-mint

## Environment

- Linux Mint 27 (Adrien), Ubuntu Resolute base, as reported by /etc/os-release.
- Community WSL root filesystem, not independently security-audited.
- WSL2 kernel 6.18.58.1; XFCE and TigerVNC.
- Intel Core i7-1185G7, Intel Iris Xe and NVIDIA GeForce MX450.
- Chrome 159.0.8154.107.

## Results

All 20 selected functional checks completed and accepted during manual testing:

| Check | Result |
| --- | --- |
| Automated installation | Pass on the tested image; required desktop dependencies already present |
| Graphical startup | Pass |
| Reconnection | Pass |
| Mouse and keyboard | Pass |
| Graphical terminal | Pass |
| WSLg preservation | Pass |
| Chrome installation and startup | Pass |
| Web browsing | Pass |
| Audio playback | Pass |
| Video through 1440p | Smooth, qualitative observation |
| 2160p video | Accepted with minor stuttering |
| Intel GPU via native WSLg | Accelerated D3D12, OpenGL 4.1 |
| NVIDIA GPU via native WSLg | Accelerated D3D12, OpenGL 4.6 |
| Microphone in Chrome | Pass using Google Translate |
| Clipboard Linux to Windows | Pass |
| Clipboard Windows to Linux | Pass |
| Fullscreen | Pass |
| Stop | Pass; no tracked session, listener or XFCE session reported; WSLg OK |
| Restart | Pass |
| Windows shortcut creation | Pass |

All seven shortcut subchecks passed: creation and operation of Desktop, Fullscreen and Stop, plus preservation of Ubuntu shortcuts.

## Limitations and follow-up

- TigerVNC session uses llvmpipe; Chrome reports software video decoding and disabled hardware acceleration. Native WSLg GPU support is not equivalent to accelerated rendering inside UeX.
- Video performance was judged visually, without controlled frame-rate or CPU measurements.
- Browser microphone capture succeeded; command-line recording test failed and remains unresolved.
- pulseaudio-utils was installed manually for diagnostics, not included in the tested installer.
- BUG-003: shortcut removal remains unresolved from earlier Ubuntu testing and was deliberately excluded from this Mint test.
- WSL_DISTRO_NAME is lost inside the isolated graphical session; shortcut commands should run from the original WSL terminal.
- Optional GPU acceleration, dynamic ports and wider distro compatibility remain future work.
- This is a manual compatibility test on one system, not a general support or security certification. No merge into main or stable release is implied.
