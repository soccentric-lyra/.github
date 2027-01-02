# Lyra

Open-source bare-metal and RTOS firmware platform for the **STM32F767ZI**, from [SOCCENTRIC](https://github.com/Soccentric): a dual-bank A/B bootloader with signed UART updates and rollback, demo applications in C and Rust on three RTOS stacks, and factory line tooling.

**Project site:** https://soccentric-lyra.github.io/ · **Target board:** NUCLEO-F767ZI · **Link:** HWLINK over the ST-LINK virtual COM port

## Start here

| If you want to | Go to |
|---|---|
| Flash the bootloader | [bootloader: getting started](https://github.com/soccentric-lyra/bootloader/blob/master/docs/getting-started.md) |
| Do it from a desktop GUI | [bootloader-gui: getting started](https://github.com/soccentric-lyra/bootloader-gui/blob/master/docs/getting-started.md) |
| Run a first application | [app-c-freertos: getting started](https://github.com/soccentric-lyra/app-c-freertos/blob/master/docs/getting-started.md) |
| Provision boards on a bench | [factory-station: getting started](https://github.com/soccentric-lyra/factory-station/blob/master/docs/getting-started.md) |

## How it fits together

```mermaid
flowchart LR
  gui["bootloader-gui"] -->|builds and flashes| boot["bootloader"]
  station["factory-station"] -->|flashes with its tools| boot
  station -->|HWLINK| ff["factory-firmware"]
  apps["five demo applications"] -->|run under| boot
  ff -->|runs under| boot
```

## Repositories

### Boot

| Repository | What it does |
|---|---|
| [bootloader](https://github.com/soccentric-lyra/bootloader) | Bare-metal A/B bootloader: dual bank, signed images, anti-rollback, trial boot and UART (HWLINK) update |
| [bootloader-gui](https://github.com/soccentric-lyra/bootloader-gui) | BOOT Flasher: PySide6 desktop app that builds, signs, flashes and uploads through the bootloader |

### Demo applications

All run under the bootloader. The C/FreeRTOS demo drives the LEDs, reads the user button, answers HWLINK commands and confirms itself after a health check; the C/Zephyr, Rust/FreeRTOS and Embassy demos match it.

| Repository | Stack |
|---|---|
| [app-c-freertos](https://github.com/soccentric-lyra/app-c-freertos) | C on FreeRTOS, with health supervision, watchdog and A/B slots |
| [app-c-zephyr](https://github.com/soccentric-lyra/app-c-zephyr) | C on Zephyr |
| [app-rust-freertos](https://github.com/soccentric-lyra/app-rust-freertos) | Rust logic on the FreeRTOS kernel with a C platform layer |
| [app-rust-zephyr](https://github.com/soccentric-lyra/app-rust-zephyr) | Rust on Zephyr, with a thin C layer for missing drivers |
| [app-rust-embassy](https://github.com/soccentric-lyra/app-rust-embassy) | `no_std` Rust on the Embassy async framework |

### Factory

| Repository | What it does |
|---|---|
| [factory-firmware](https://github.com/soccentric-lyra/factory-firmware) | First application on a fresh board: writes system info, calibration data and the diagnostic map |
| [factory-station](https://github.com/soccentric-lyra/factory-station) | HWVAL Factory: PySide6 bench tool that takes a blank board to a verified, provisioned unit; can run against a simulated board |
| [factory-data-gui](https://github.com/soccentric-lyra/factory-data-gui) | Retired, kept for history. Use `factory-station` |

### Hardware and website

| Repository | What it is |
|---|---|
| [Lyra-Hardware-Reference-Design](https://github.com/soccentric-lyra/Lyra-Hardware-Reference-Design) | STM32F767 industrial I/O controller and DIN-rail enclosure, revision A (KiCad, FreeCAD) |
| [soccentric-lyra.github.io](https://github.com/soccentric-lyra/soccentric-lyra.github.io) | Source of the project site |

## Contributing and support

- **Bugs and ideas:** open an issue in the repository concerned, before starting significant work.
- **Pull requests:** fork, branch from `master`, keep each one to a single change, and say how you tested it. The Lyra hardware repository uses `main`. See the [contributing guide](https://github.com/soccentric-lyra/.github/blob/master/CONTRIBUTING.md). SOCCENTRIC may ask you to sign a contributor license agreement before merging.
- **Security problems:** do not open a public issue. Follow the [security policy](https://github.com/soccentric-lyra/.github/blob/master/SECURITY.md).
- **Contact:** hello@soccentric.com

## License

Free under AGPL-3.0 for personal use, education, research and prototyping; for closed-source products, contact info@soccentric.com for a production license. Software is dual licensed: [AGPL-3.0-only](https://github.com/soccentric-lyra/.github/blob/master/LICENSE), or a [proprietary license](https://github.com/soccentric-lyra/.github/blob/master/LICENSE-PROPRIETARY.md) for use on other terms, such as keeping your source closed. The [hardware reference design](https://github.com/soccentric-lyra/Lyra-Hardware-Reference-Design) is under CERN-OHL-P-2.0. Third-party code keeps its own license.
