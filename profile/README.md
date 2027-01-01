# Lyra

Open-source firmware platform for the **STM32F767ZI** microcontroller on the NUCLEO-F767ZI board, from [SOCCENTRIC](https://github.com/Soccentric).

The bootloader and the applications share one serial protocol, HWLINK, over the board's ST-LINK USB port. The desktop tools use it to update, provision and check a board.

Start with [bootloader](https://github.com/soccentric-lyra/bootloader), then pick a demo application.

Project site: https://soccentric-lyra.github.io/

## Repositories

| Repository | Purpose |
|---|---|
| [bootloader](https://github.com/soccentric-lyra/bootloader) | A/B bootloader with serial update, trial boot and rollback (C) |
| [bootloader-gui](https://github.com/soccentric-lyra/bootloader-gui) | Desktop app that flashes the bootloader and demo apps |
| [app-c-freertos](https://github.com/soccentric-lyra/app-c-freertos) | Demo application in C on FreeRTOS |
| [app-c-zephyr](https://github.com/soccentric-lyra/app-c-zephyr) | Demo application in C on Zephyr |
| [app-rust-freertos](https://github.com/soccentric-lyra/app-rust-freertos) | Demo application in Rust on FreeRTOS |
| [app-rust-embassy](https://github.com/soccentric-lyra/app-rust-embassy) | Demo application in Rust on Embassy |
| [app-rust-zephyr](https://github.com/soccentric-lyra/app-rust-zephyr) | Demo application in Rust on Zephyr |
| [factory-firmware](https://github.com/soccentric-lyra/factory-firmware) | First firmware on a new board; stores its factory data |
| [factory-station](https://github.com/soccentric-lyra/factory-station) | Bench tool that loads, provisions and validates boards |
| [factory-data-gui](https://github.com/soccentric-lyra/factory-data-gui) | Deprecated; replaced by factory-station |
| [Lyra-Hardware-Reference-Design](https://github.com/soccentric-lyra/Lyra-Hardware-Reference-Design) | Reference board and enclosure |

## Licensing

Free under AGPL-3.0 for personal use, education, research and prototyping. For closed-source products, contact info@soccentric.com for a production license.

Contributions are welcome: see the [contributing guide](https://github.com/soccentric-lyra/.github/blob/master/CONTRIBUTING.md). Report security problems as described in the [security policy](https://github.com/soccentric-lyra/.github/blob/master/SECURITY.md), not in a public issue.
