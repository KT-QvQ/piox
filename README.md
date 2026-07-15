# piox

`piox` is a small PlatformIO helper for WSL2. It builds projects inside WSL and
uses Windows `esptool.exe` to flash Windows COM ports.

## Requirements

- WSL2
- PlatformIO Core
- Windows PowerShell available as `powershell.exe`
- Windows `esptool.exe` on `PATH`, or `PIOX_ESPTOOL_WIN` configured

## Install

```bash
./install.sh
```

The installer places `piox` in `${PREFIX:-$HOME/.local}/bin`. Make sure that
directory is included in `PATH`.

To install to another prefix:

```bash
PREFIX=/usr/local ./install.sh
```

## Commands

Run commands from a PlatformIO project or one of its subdirectories:

```bash
piox build
piox flash COM6
piox all COM6
piox monitor COM6
piox monitor COM6 9600
piox ports
piox doctor
piox version
```

`piox flash` reads PlatformIO build metadata and the selected board manifest.
The MCU, flash settings, image list, and image offsets therefore follow the
current project instead of using a fixed ESP32 layout.

## Configuration

The optional configuration file is:

```text
${XDG_CONFIG_HOME:-$HOME/.config}/piox/config
```

It uses shell assignment syntax. Environment variables take precedence.
Common overrides include:

```bash
PIOX_PIO=/path/to/pio
PIOX_ENV=my_environment
PIOX_ESPTOOL_WIN='C:\path\to\esptool.exe'
PIOX_MONITOR_BAUD=115200
PIOX_CHIP=esp32s3
PIOX_BAUD=460800
PIOX_FLASH_MODE=dio
PIOX_FLASH_FREQ=80m
PIOX_FLASH_SIZE=8MB
```

Flash overrides are normally unnecessary because project metadata is used by
default.

## License

MIT
