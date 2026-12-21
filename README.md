[![License: MITNC-1.0](https://img.shields.io/badge/License-MITNC--1.0-red.svg)](https://github.com/the-shop/mitnc/blob/main/LICENSE)

# piox

`piox` 是一个面向 WSL2 的轻量 PlatformIO 命令包装器。它在 WSL 中使用 PlatformIO 编译项目，并调用 Windows `esptool.exe` 直接通过 Windows COM 口烧录 ESP32 固件。

```bash
piox build
piox flash COM6
piox all COM6
piox monitor COM6
```

## 功能

- 从当前目录向上查找 `platformio.ini`
- 自动读取 PlatformIO 环境
- 在 WSL 中执行增量编译
- 直接使用 Windows COM 口，无需 `usbipd attach`
- 支持 `build`、`flash`、`all`、`monitor`、`ports`、`doctor` 等命令
- 可通过环境变量或配置文件覆盖工具路径和烧录参数

## 适用范围

`piox` 从当前 PlatformIO 环境的板卡清单和 `idedata.json` 自动读取 MCU、Flash 参数、镜像列表及烧录地址。不同 ESP32 芯片或自定义分区项目会使用各自的项目配置，不依赖固定烧录布局。

## 环境要求

- WSL2
- WSL 中已安装 PlatformIO Core
- Windows 中已安装 Python 和 `esptool.exe >= 5`
- Windows 已将设备识别为 COM 串口
- USB 设备当前归 Windows 使用，而不是通过 `usbipd attach` 交给 WSL

## 安装

```bash
git clone https://github.com/KT-QvQ/piox.git
cd piox
./install.sh
```

默认安装到 `~/.local/bin/piox`。如果该目录不在 `PATH` 中，将下面一行加入 `~/.bashrc`：

```bash
export PATH="$HOME/.local/bin:$PATH"
```

也可以指定安装目录：

```bash
PIOX_INSTALL_DIR="$HOME/bin" ./install.sh
```

## 使用

进入 PlatformIO 项目或其子目录。

### 编译

```bash
piox build
```

### 查看 Windows 串口

```bash
piox ports
```

### 烧录现有构建产物

```bash
piox flash COM6
```

COM 端口不区分大小写：

```bash
piox flash com6
```

### 编译并烧录

```bash
piox all COM6
```

### 串口监视

```bash
piox monitor COM6
piox monitor COM6 9600
```

默认波特率为 `115200`，按 `Ctrl+C` 退出。

### 环境诊断

```bash
piox doctor
piox version
```

## 配置

`piox` 会自动加载：

```text
~/.config/piox/config
```

可从示例开始：

```bash
mkdir -p ~/.config/piox
cp config.example ~/.config/piox/config
```

常用配置：

```bash
# PlatformIO 可执行文件不在 PATH 时设置
PIOX_PIO="$HOME/.platformio/penv/bin/pio"

# PlatformIO 使用了自定义 core 目录时设置
PLATFORMIO_CORE_DIR="$HOME/.platformio"

# Windows esptool.exe 无法自动发现时设置
PIOX_ESPTOOL_WIN='C:\Python311\Scripts\esptool.exe'

# 多环境项目指定环境
PIOX_ENV="m5stamplc"
```

所有配置均可临时通过环境变量覆盖：

```bash
PIOX_ENV=release PIOX_BAUD=921600 piox all COM6
```

完整变量见 [config.example](./config.example)。

## PlatformIO 查找顺序

1. `PIOX_PIO`
2. 当前 `PATH` 中的 `pio`
3. `~/.platformio/penv/bin/pio`

Windows esptool 优先使用 `PIOX_ESPTOOL_WIN`，否则通过 PowerShell 的 `Get-Command esptool.exe` 自动查找。

## 多环境项目

默认使用项目配置中的第一个环境。可显式指定：

```bash
PIOX_ENV=myenv piox build
PIOX_ENV=myenv piox all COM6
```

## 常见问题

### 找不到 COM 口

先检查：

```bash
piox ports
```

如果设备已 attach 到 WSL，在 Windows PowerShell 中归还：

```powershell
usbipd list
usbipd detach --busid <BUSID>
```

### esptool 无法连接

- 关闭占用 COM 口的串口监视器
- 确认 COM 口正确
- 让设备进入下载模式后重试

### 项目使用不同 Flash 布局

无需手工配置地址，`piox` 会读取 PlatformIO 生成的镜像列表和烧录偏移。`PIOX_CHIP`、`PIOX_FLASH_MODE`、`PIOX_FLASH_FREQ` 和 `PIOX_FLASH_SIZE` 仅用于显式覆盖项目配置。

## 卸载

```bash
./uninstall.sh
```

## License

[MITNC-1.0](./LICENSE)
