# AVR resources for ATmega32u4

<!---
vim: tw=74 ai ts=4 sts=4 expandtab:
-->

Here are memos on AVRs with focus on newer hardware USB chips.

Some related topics are in separate pages:

* [basics for Arduino](Arduino).
* [basics for serial based AVR ATmega328](ATmega328).
* [basics for AVR GCC](avr-gcc).
* [pinout of Teensy and list of ATmega32u4 boards](Teensy).

## Chips and board:

* ATmega8u2  Flash  8KiB
    * Board: Arduino UNO serial
* ATmega32u4 Flash 32KiB
    * Board: Teensy, Arduino Leonardo, pro micro, Arduino micro
* AT90USB1287 Flash 128KiB
    * Board: AT90USBKEY2

## Programming approaches

Hardware USB enabled AVR chips can be programmed in 3 ways:

* SPI (Serial Peripheral Interface) connection to ISP (In System Programmer)
    * Host program: avrdude
    * hardware (ISP):
        * FT232 based ISP (My toy) http://goofing-with-computer.blogspot.jp/2014/09/ft-232r.html (-c ttl232r)
        * Arduino based ISP (The best known method) https://www.arduino.cc/en/Tutorial/ArduinoISP running ISP sketch https://github.com/rsbohn/arduinoisp (-c avrisp)
        * AVRISP mkII (-c avrisp2)
* USB connections -- Requires bootloader code on chip
    * CDC (AVR910) Leonardo /pro micro bootloader, host: avrdude
    * DFU (AVR282) native ATmega32u4 boot loader, host: dfu-programmer or flip(win)
    * HID Teensy 2.0 bootloader/nanoBoot, host: teensy_loader_cli or hid_bootloader_cli
* High voltage programming -- last resort for bricked EEPROM chips
    * Host program: avrdude http://www.atmel.com/webdoc/stk500/stk500.highVoltageProgramming.html
    * Hardware (ISP): ARDUINO UNO based http://mightyohm.com/blog/2008/09/arduino-based-avr-high-voltage-programmer/

Programs are stored in the FLASH.

### Bootloader:

* DFU Class USB AVR Bootloader (Device Firmware Update)
    * USBIF DFU Class Standard
    * Host Controller Application: `FLIP` (Windows), `dfu-programmer` (Linux)
    * Standard Arduino like
    * AVR code:
        * 4KiB: Atmel DFU (Bare chip comes with this) (closed source)
		* 4KiB?: LUFA DFU (http://www.fourwalledcubicle.com/LUFA.php)
        * 4KiB: Leonardo DFU (Arduino+LUFA)
* HID Class USB AVR Bootloader (Human Interface Device)
    * USBIF HID Class Standard 
    * Teensy Programming Protocol Specification
    * Host Controller Application:
        * `hid_bootloader_cli` (LUFA)
        * `teensy_loader_cli` modified https://github.com/osamuaoki/teensy_loader_cli
        * `teensy_loader_cli` https://github.com/PaulStoffregen/teensy_loader_cli (Only for Teensy)
    * AVR code:
		* 4KiB?: LUFA HID (http://www.fourwalledcubicle.com/LUFA.php)
		* 512B: Teensy (striped down firmware, proprietary)
		* 512B: nanoBoot (teensy compatible GPL3 firmware, https://github.com/volium/nanoBoot )
* CDC Class USB AVR Bootloader (Communications Device Class)
    * AVR109 protocol via virtual serial port
    * Host Controller Application:
		* `avrdude -c AVR109`
    * AVR code:
		* 4KiB?: LUFA CDC (http://www.fourwalledcubicle.com/LUFA.php)
		* 4KiB?: Caterina ??
            * https://github.com/arduino/Arduino/tree/master/hardware/arduino/avr/bootloaders/caterina
            * https://github.com/adafruit/Caterina-Bootloader
* Mass Storage Class USB AVR Bootloader
* Printer Class USB AVR Bootloader

See [LUFA](lufa).

## EEPROM (Fuse)

Fuse calculator:

* http://www.engbedded.com/fusecalc/

### FUSE Teensy board: (JTAG disabled)

* lfuse: 5F LSB 01011111 External clk, 8-16MHz 
* mfuse: DF MSB 11011111 512 bytes, $3F00, CLK/8, SUT1, using HWB
* efuse: F4 EXT 11110100 2.4V BOD, HWBE

### FUSE Teensy compatible board: (JTAG disabled)

* lfuse: 5F LSB 01011111 External clk, 8-16MHz 
* mfuse: D9 MSB 11011001 4096 bytes, $3800, CLK/8, SUT1, using HWB
* efuse: F5 EXT 11110101 2.2V BOD, HWBE

Boot loader did not show VID/PID after reset??? (Missing HID programing
interface)

### FUSE Default atmega32u4:

For 32KiB chip: (JTAG enabled)

* 4KiB firmware: -U lfuse:w:0x5e:m -U hfuse:w:0x99:m -U efuse:w:0xf3:m
* 512B firmware: -U lfuse:w:0x5e:m -U hfuse:w:0x9f:m -U efuse:w:0xf3:m

For 8KiB chip:

* 4KiB firmware: -U lfuse:w:0x5e:m -U hfuse:w:0xd9:m -U efuse:w:0xf4:m
* 512B firmware: -U lfuse:w:0x5e:m -U hfuse:w:0xdf:m -U efuse:w:0xf4:m

NOTE: V-USB means software emulated USB on non-hardware-USB capability chip. https://deskthority.net/workshop-f7/bootloaders-t7608.html

### Memory size

The bootloader is located at the bottom of flash memory space.

Key numbers
```
512B             200H
1024B            400H
2048B            800H
16KiB - 512B    3C00H
16KiB -1024B    3A00H
16KiB -2048B    3800H
16KiB           4000H
32KiB - 512B    7C00H
32KiB -1024B    7A00H
32KiB -2048B    7800H
32KiB           8000H
64KiB          10000H
128KiB         20000H
```

1 word = 2 byte

<!> Size needs to be verified with bin file.

### LUFA related resources

* WEB: http://fourwalledcubicle.com/LUFA.php
    * GIT: https://github.com/abcminiuser/lufa
* Tutorial: http://fourwalledcubicle.com/AVRArticles.php
    * GIT: https://github.com/abcminiuser/avr-tutorials

hid_bootloader_cli in LUFA is modified Teensy CLI.  This should be good drop in replacement (except for ARM based teensy 3 support etc.)

FYI: "Let’s shorten the bootloader time of the Leonardo/Micro/Esplora": http://www.leonardomiliani.com/en/2013/accorciamo-i-tempi-del-bootloader-della-leonardomicroesplora/

I have made updated bootloader cli based on the newer teensy_loader_cli to support
LUFA HID bootloader with hid_bootloader_cli as
https://github.com/osamuaoki/teensy_loader_cli




