# OpenDeck VSD Inside N1 Plugin

An unofficial [OpenDeck](https://github.com/4ndv/opendeck) plugin for the **VSD Inside N1** control surface.

This repository contains the plugin source, build scripts, and device rules needed to use the N1 with OpenDeck.

## Contents

- [Compatibility](#compatibility)
- [Installation](#installation)
  - [Linux](#linux)
  - [Windows](#windows)
- [Device layout](#device-layout)
- [Building from source](#building-from-source)
- [Adding support for other devices](#adding-support-for-other-devices)
- [Acknowledgments](#acknowledgments)
- [Disclaimer](DISCLAIMER.md)

## Compatibility

- **OpenDeck:** version 2.5.0 or newer
- **Supported device:** VSD Inside N1
- **USB ID:** `5548:1002`

Support for similar devices, such as the Mirabox N1, may be possible with adjustments to the udev rules and a rebuilt plugin. Compatibility with other devices is not guaranteed.

## Installation

Download the latest package from the [GitHub Releases page](https://github.com/Dark-MMO/opendeck-vsd-n1/releases).

### Linux

1. Download the latest release archive from [Releases](https://github.com/Dark-MMO/opendeck-vsd-n1/releases).
2. In OpenDeck, open **Plugins → Install from file** and select the downloaded archive.
3. Install the [udev rules](40-opendeck-vsd-n1.rules) by copying the file to `/etc/udev/rules.d/`.
4. Reload the udev rules:
   ```sh
   sudo udevadm control --reload-rules
   ```
5. Disconnect and reconnect the device, then restart OpenDeck.

### Windows

1. Download `opendeck-n1.plugin.zip` from the [repository's Releases page](https://github.com/Dark-MMO/opendeck-vsd-n1/releases).
2. In OpenDeck, open **Plugins → Install from file** and select the downloaded ZIP archive.

To build and install the plugin yourself, install Rust with the MSVC toolchain and the Visual Studio C++ Build Tools. Close OpenDeck, then run:

```powershell
powershell -ExecutionPolicy Bypass -File .\build-windows.ps1 -Install
```

## Device layout

OpenDeck presents a grid that is three columns wide and seven rows tall, with a knob positioned below the grid. On the physical N1, the knob is located at the top right.

| OpenDeck control | Physical N1 control |
| --- | --- |
| Row 1, slots 1–2 | Two round buttons (no display) |
| Row 1, slot 3 | Unused |
| Row 2 | Three small displays (display only) |
| Rows 3–7 | 15 LCD keys |
| Knob slot below the grid | Knob (rotate and press) |

If the small displays appear cropped or too small, set the `OPENDECK_N1_STRIP_SIZE` environment variable. Its default value is `64`; try `80` and restart OpenDeck.

## Building from source

### Prerequisites

The provided build workflow expects:

- Linux
- Rust 1.87 or newer
- The `x86_64-unknown-linux-gnu` and `x86_64-pc-windows-gnu` Rust targets
- GCC with Windows cross-compilation support
- Docker
- [just](https://just.systems)

On Arch Linux, install the required packages with:

```sh
sudo pacman -S just mingw-w64-gcc mingw-w64-binutils
```

Add the required Rust target:

```sh
rustup target add x86_64-pc-windows-gnu
rustup target add x86_64-unknown-linux-gnu
```

### Prepare the build environment

```sh
just prepare
```

This prepares the Docker image used for macOS cross-compilation.

### Build release packages

```sh
just package
```

## Adding support for other devices

For general guidance on adding device support to OpenDeck plugins, see the [OpenDeck device support wiki](https://github.com/4ndv/opendeck-akp03/wiki/Adding-support-for-new-devices).

## Acknowledgments

This project builds on the work and examples provided by other OpenDeck plugins for non-Elgato devices. Thanks to the OpenDeck community and contributors whose work made this project possible.

For community discussion and additional OpenDeck information, visit the [OpenDeck Discord community](https://discord.gg/opendeck).
