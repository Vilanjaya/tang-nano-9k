# Tang Nano 9K projects

My FPGA projects for the Sipeed Tang Nano 9K (Gowin GW1NR-9C), written in Verilog,
from simple to complex.

| Project | What it does |
|---|---|
| [Blink LED](Blink_led) | Blinks one LED once a second |
| [Knight Rider](knight_rider) | A light runs back and forth along the six LEDs |
| [RISC-V computer](https://github.com/Vilanjaya/riscv-hdmi-computer) | A 32 bit processor with HDMI text output, a USB program loader and 11 programs, in its own repository |

[![Snake on the RISC-V computer](https://raw.githubusercontent.com/Vilanjaya/riscv-hdmi-computer/main/docs/images/11_snake.png)](https://github.com/Vilanjaya/riscv-hdmi-computer)

*Snake on the RISC-V computer (picture from its software model)*

## Try one

You need the board, a USB cable and Gowin Programmer.

1. Connect the board and open Gowin Programmer.
2. Choose the device GW1NR-9C and the operation "SRAM Program".
3. Choose a file from `prebuilt/`, such as `knight_rider.fs`, and start.

This lasts until the board is unplugged and does not change what is stored on it.

## Build one

Open the `.gprj` file in the project's folder with the Gowin IDE (V1.9.11.03 Education was
used) and choose Run All. The result is in the project's `impl/pnr` folder.

## Licence

[MIT](LICENSE)
