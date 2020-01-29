# Resources for USB AVR chips

<!---
vim: tw=74 ai ts=4 sts=4 expandtab:
-->

Here are memos on AVRs with focus on newer hardware USB chips.

Some related topics are in separate pages:

* [basics for Arduino](Arduino).
* [basics for serial based AVR ATmega328](ATmega328).
* [basics for AVR GCC](avr-gcc).
* [pinout of Teensy and list of ATmega32u4 boards](Teensy).

## USB enabled AVR chips and board:

* ATmega8u2  Flash  8KiB
    * Board: Arduino UNO R2 serial 
* ATmega16u2  Flash  16KiB
    * Board: Arduino UNO R3 serial 
* ATmega32u4 Flash 32KiB
    * Board: Teensy1.0, Teensy2.0, Arduino Leonardo, pro micro, Arduino micro, many badusb usb virtual keyboard (16MHz)
* AT90USB1286 Flash 128KiB -- discont. from 2019?
    * Board: Teensy2.0++ (16MHz)
* AT90USB1287 Flash 128KiB -- USB OTG support
    * Board: AT90USBKEY2  (8MHz)

## Programming USB enabled AVR chips

Hardware USB enabled AVR chips can be programmed in 3 ways:

* SPI (Serial Peripheral Interface) connection to ISP (In System Programmer)
    * No bootloader on chip.  Just hardware! (MOSI/MISO/...)
    * Host program on PC: avrdude
    	* [AVR910](http://www.atmel.com/Images/Atmel-0943-In-System-Programming_ApplicationNote_AVR910.pdf)
    * Programming hardware (ISP programmer):
        * AVRISP mkII (-c avrisp2)
        * FT232 based ISP (My toy) https://github.com/osamuaoki/avrdude-friend (-c ttl232r)
        * Arduino based ISP (old AVR-ISP-like)
			* https://www.arduino.cc/en/Tutorial/ArduinoISP running ISP sketch https://github.com/rsbohn/arduinoisp (-c avrisp)
    		* Hardware (ISP): ARDUINO UNO based http://mightyohm.com/blog/2008/09/arduino-based-avr-high-voltage-programmer/
* USB connections -- Requires bootloader code on chip
	* CDC Class USB AVR Bootloader (Communications Device Class)
    	* Board: Leonardo bootloader
		* Host: `avrdude -c AVR109`
    		* [AVR109](http://www.atmel.com/images/doc1644.pdf)
		* Bootloaders:
			* 4KiB?: LUFA CDC (http://www.fourwalledcubicle.com/LUFA.php)
			* 4KiB?: Caterina ??
            	* https://github.com/arduino/Arduino/tree/master/hardware/arduino/avr/bootloaders/caterina
            	* https://github.com/adafruit/Caterina-Bootloader
    * DFU Class USB AVR Bootloader (Device Firmware Update)
    	* Host Application: `FLIP` (Windows), `dfu-programmer` (Linux)
        * [AVR282: USB Firmware Upgrade for AT90USB](http://www.atmel.com/images/doc7769.pdf)
        * [USB DFU Bootloader Datasheet](http://www.atmel.com/Images/doc7618.pdf)
        * Arduino Uno's AVR USB chip uses this.
    	* Bootloaders:
        	* 4KiB: Atmel DFU? (Bare chip comes with this) (closed source)
			* 4KiB?: LUFA DFU (http://www.fourwalledcubicle.com/LUFA.php)
        	* 4KiB: Leonardo DFU (Arduino+LUFA)
    * HID Class USB AVR Bootloader (Human Interface Device)
    	* Teensy Programming Protocol Specification (pjrc)
		* Bootloaders:
			* 4KiB?: LUFA HID (http://www.fourwalledcubicle.com/LUFA.php)
			* 512B: Teensy (striped down firmware, proprietary)
			* 512B: nanoBoot (teensy compatible GPL3 firmware, https://github.com/volium/nanoBoot )
    	* Host Controller Application:
        	* `hid_bootloader_cli` (LUFA)
        	* `teensy_loader_cli` modified https://github.com/osamuaoki/teensy_loader_cli
        	* `teensy_loader_cli` https://github.com/PaulStoffregen/teensy_loader_cli (Only for Teensy)
	* Mass Storage Class USB AVR Bootloader
	* Printer Class USB AVR Bootloader
* High voltage programming -- last resort for bricked EEPROM chips
    * Host program: avrdude http://www.atmel.com/webdoc/stk500/stk500.highVoltageProgramming.html

See [LUFA](lufa).

## EEPROM (Fuse)

See [AVR fuses](fuse)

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




