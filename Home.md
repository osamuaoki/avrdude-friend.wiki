# Memos on AVR chips

<!---
vim: tw=74 ai ts=4 sts=4 expandtab:
-->

Here are memos on AVR chips.

* [Serial AVR chips](Serial-AVR-chips), e.g., ATmega32u4.
* [USB AVR chips](USB-AVR-chips), e.g., ATmega328p
* [AVR GCC](AVR-GCC).
* [Arduino](Arduino).
* [pinout of Teensy and list of ATmega32u4 boards](Teensy).

## ISP

Hardware SPI based Flash programming access are refferred un 3 ways, confusing but the same things:

* In-system programming (ISP) -- AVR terminology
* In-Circuit Serial Programming (ICSP) -- Arduino board header
* Serial periphearal interface (SPI) -- Interface hardware

Here SPI (serial periphearal interface) is used ti connect periphearal uncluding serual NOR Flash memory:

*   MOSI        =   Master Out  /   Slave In
*   MISO        =   Master In   /   Slave Out
*   SCK/SCLK    =  serial clock
