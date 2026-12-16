# UeX — Ubuntu Experience for Windows

[Português (Brasil)](README.pt-BR.md)

UeX launches an XFCE desktop on Windows using WSL2 and TigerVNC, preserving native WSLg.

**Status: 0.3.0-alpha — experimental, not production-ready.** Manual functional tests passed on Ubuntu 26.04 and Ubuntu-based Linux Mint 27, on one test system. The consolidated build still requires a fresh-install regression test.

## Installation

Requires WSL2 with WSLg, a normal Linux user with sudo access, and Ubuntu or Ubuntu-based Linux Mint. LMDE is not supported. Other versions are unvalidated. Download and extract the source archive, then run:

```bash
bash tests/check-syntax.sh
bash install.sh
uex --doctor
uex --win
```

The first launch may ask for a VNC password and sudo authentication. Use `uex --full`, `uex --stop`, `uex --restart`, `uex --status` and `uex --help` as needed.

## Windows integration

From the original WSL terminal, run `uex --shortcut` to create per-distribution, per-user Desktop, Fullscreen and Stop shortcuts. Windows interoperability must be enabled. Names currently accept ASCII letters, digits, dots, underscores and hyphens (Linux user names follow the script's validation). Shortcut removal is a known issue; remove the corresponding shortcuts manually if necessary.

## Validation and limitations

- [Ubuntu validation](docs/VALIDATION-UBUNTU.md)
- [Linux Mint validation](docs/VALIDATION-LINUX-MINT.md)
- [Known issues](docs/KNOWN-ISSUES.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)
- [Roadmap](ROADMAP.md)
- [Changelog](CHANGELOG.md)
- [Contributing](CONTRIBUTING.md)

Audio, video, browser microphone and bidirectional clipboard were manually tested. Video was smooth through 1440p, with minor stuttering at 2160p. VNC rendering is software-based; native WSLg GPU acceleration is separate. One VNC session at a time is recommended (fixed port 5902). Chrome and VTA artwork are not bundled. Use trusted distribution images.

To uninstall, stop UeX and run `bash uninstall.sh` from the extracted source. User settings and installed distribution packages are retained; check Windows shortcuts manually.

## License

[MIT](LICENSE). Third-party software, trademarks and artwork retain their respective rights. UeX is independent and is not an official Ubuntu, Linux Mint, Microsoft or Kali Linux product.
