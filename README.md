# UeX — Ubuntu Experience for Windows

[Português (Brasil)](README.pt-BR.md)

UeX is an experimental project for launching a complete Ubuntu XFCE desktop on Windows through WSL2 and TigerVNC, while preserving WSLg.

**Status: pre-alpha — 0.1.0 in development.** A manual proof of concept has been demonstrated on Ubuntu 26.04.1 LTS. The installer, launcher and Windows shortcuts are not yet available.

## Goals

- Minimal, reproducible installation.
- Windowed and fullscreen desktop modes.
- Private mount namespace for VNC X11 sockets, preserving WSLg.
- Local-only authenticated VNC and an unprivileged desktop session.
- Optional Windows desktop and Start menu shortcuts.
- Optional VTA Edition artwork, separate from the core.

## Planned usage (not available yet)

```bash
bash install.sh
uex --win
uex --full
uex --status
uex --stop
```

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)
- [Roadmap](ROADMAP.md)
- [Changelog](CHANGELOG.md)
- [Contributing](CONTRIBUTING.md)

## License

The project code is licensed under the [MIT License](LICENSE). Third-party software, trademarks and artwork retain their respective rights. UeX is an independent project, not an official Ubuntu, Microsoft or Kali Linux product.

## Windows shortcuts (experimental)

From the original WSL terminal after installation, run `uex --shortcut` to create Desktop, Fullscreen and Stop shortcuts for the current distribution and Linux user. Run `uex --remove-shortcut` before uninstalling to remove those shortcuts. Windows interoperability must be enabled. Shortcut creation is pending runtime validation; use distribution names containing ASCII letters, digits, dots, underscores or hyphens.
