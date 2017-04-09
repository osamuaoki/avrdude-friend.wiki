# LUFA: Free USB Stack Library

<!---
vim: tw=74 ai ts=4 sts=4 expandtab:
-->

LUFA is licensed under the MIT license.

* The latest LUFA release: http://www.fourwalledcubicle.com/LUFA.php
* [LUFA Library Documentation (151115)](http://www.fourwalledcubicle.com/files/LUFA/Doc/151115/html/)

This seems to be preferred library over:

* Atmel USB AVR Stack (Atmel Inc.)
* PJRC Teensy Stack (Paul Stoffregen)
* V-USB (Objective Development)

## Bootloaders

### LUFA bootloader 

LUFA offers good varieties of bootloaders.

* DFU Class USB AVR Bootloader (Device Firmware Update)
    * USBIF DFU Class Standard
    * Atmel USB Bootloader Datasheet
    * Standard Arduino like
    * Host Controller Application: `FLIP` (Windows), `dfu-programmer` (Linux)
* HID Class USB AVR Bootloader (Human Interface Device)
    * USBIF HID Class Standard 
    * Teensy Programming Protocol Specification
    * Host Controller Application: `hid_bootloader_cli`
* CDC Class USB AVR Bootloader (Communications Device Class)
    * AVR109 protocol via virtual serial port
    * Host Controller Application: `avrdude -c AVR109`
* Mass Storage Class USB AVR Bootloader
* Printer Class USB AVR Bootloader

#### nanoBoot bootloader

nanoBoot is a free (MIT) HID bootloader for ATmega32U4 which can fit in the 512B size.

* https://github.com/volium/nanoBoot (upstream)
* https://github.com/osamuaoki/nanoBoot (my touch-up)

[LUFA](lufa.md) also has free HID bootloader but it is larger.

### Caterina bootloader

Caterina is arduino bootloader for Leonardo offering DFU Class from Arduno

### Non-free bootloader

Teensy loader and ATMEL bootloaders are proprietary.








