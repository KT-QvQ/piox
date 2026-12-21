[![License: MITNC-1.0](https://img.shields.io/badge/License-MITNC--1.0-red.svg)](https://github.com/the-shop/mitnc/blob/main/LICENSE)

# piox

`piox` is a small PlatformIO command wrapper for WSL2. It builds projects with PlatformIO inside WSL and flashes ESP32 firmware through a Windows COM port using Windows `esptool.exe`.

```bash
piox build
piox flash COM6
piox all COM6
piox monitor COM6
```

## Requirements

- WSL2
- PlatformIO Core installed in WSL
- Python and `esptool.exe >= 5` installed on Windows
- The USB serial device must belong to Windows, not be attached to WSL with usbipd

## Install

```bash
git clone https://github.com/KT-QvQ/piox.git
cd piox
./install.sh
```

The default destination is `~/.local/bin/piox`. Use another directory when needed:

```bash
PIOX_INSTALL_DIR="$HOME/bin" ./install.sh
```

## Commands

Run these from a PlatformIO project or any of its subdirectories:

```bash
piox build        # Build the current project
piox ports        # List Windows COM ports
piox flash COM6   # Flash existing build artifacts
piox all COM6     # Build, then flash
piox monitor COM6 # Monitor at 115200 baud
piox doctor       # Check dependencies and project discovery
piox version      # Print piox, PlatformIO, and esptool versions
```

COM port names are case-insensitive.

## Configuration

`piox` loads `~/.config/piox/config` when present. Copy [config.example](./config.example) to get started.

PlatformIO lookup order:

1. `PIOX_PIO`
2. `pio` from `PATH`
3. `~/.platformio/penv/bin/pio`

Windows esptool is loaded from `PIOX_ESPTOOL_WIN` or discovered with PowerShell `Get-Command esptool.exe`.

Flash images, offsets, MCU, and flash settings are read from the active PlatformIO environment and its generated `idedata.json`. Different ESP32 targets and custom partition layouts therefore follow their project configuration automatically.

## License

[MITNC-1.0](./LICENSE)
