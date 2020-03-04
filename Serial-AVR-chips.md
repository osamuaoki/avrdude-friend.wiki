# Serial AVR chips

<!---
vim: tw=74 ai ts=4 sts=4 expandtab:
-->

Here are memos on AVRs with focus on old serial chips.

## Chips and board:

* ATmega164p                    Flash 16KiB
* ATmega328p                    Flash 32KiB
    * Arduino UNO
    * Arduino UNO clones

## Programming approaches

Serial AVR chips can be programmed in 3 ways:

* SPI (Serial Peripheral Interface) connection to ISP (In System Programmer)
    * Host program: avrdude
    * hardware (ISP):
        * FT232 based ISP (My toy) http://goofing-with-computer.blogspot.jp/2014/09/ft-232r.html (-c ttl232r)
        * Arduino based ISP (The best known method) https://www.arduino.cc/en/Tutorial/ArduinoISP running ISP sketch https://github.com/rsbohn/arduinoisp (-c avrisp)
        * AVRISP mkII (-c avrisp2)
* Serial connections -- Requires bootloader code on chip
    * native ATmega328p boot loader, host: dfu-programmer or flip(win)
    * optiboot boot loader, host: dfu-programmer or flip(win)
* High voltage programming -- last resort for bricked EEPROM chips
    * Host program: avrdude http://www.atmel.com/webdoc/stk500/stk500.highVoltageProgramming.html
    * Hardware (ISP): ARDUINO UNO based http://mightyohm.com/blog/2008/09/arduino-based-avr-high-voltage-programmer/

## EEPROM (Fuse)

Fuse calculator:

* http://www.engbedded.com/fusecalc/

See more on [AVR fuses](AVR-fuse)

## Bootloader:

*  4KiB:  Atmel stk500 bootloader
*  4KiB:  Old Arduino  bootloader
*  512B:  optiBoot

Let's check recent Arduino Uno/Nano

```
$ sudo avrdude -p  ATmega328P -c ttl232r -n -F  -U lfuse:r:-:h -U hfuse:r:-:h -U efuse:r:-:h -U lock:r:-:r

avrdude: AVR device initialized and ready to accept instructions

Reading | ################################################## | 100% 0.01s

avrdude: Device signature = 0x1e950f (probably m328p)
avrdude: reading lfuse memory:

Reading | ################################################## | 100% 0.00s

avrdude: writing output file "<stdout>"
0xff
avrdude: reading hfuse memory:

Reading | ################################################## | 100% 0.00s

avrdude: writing output file "<stdout>"
0xde
avrdude: reading efuse memory:

Reading | ################################################## | 100% 0.00s

avrdude: writing output file "<stdout>"
0xfd
avrdude: reading lock memory:

Reading | ################################################## | 100% 0.00s

avrdude: writing output file "<stdout>"

avrdude: safemode: Fuses OK (E:FD, H:DE, L:FF)

avrdude done.  Thank you.
```

This means (1==unchecked!)

*  Ext. Crystal Osc. 8MHz; startup 16K CK/14 + 65 ms [CKSEL=1111, SUT=11]
*  Clock output on PORTB0; [CKOUT=1] (unchecked)
*  Divide clock by 8 internally; [CKDIV8=1] (unchecked)
*  Boot Reset vector Enabled (default address=$0000); [BOOTRST=0] (checked)
*  Bootflash section size=256 words, Boot start address $3f99 BOOTSZ=11
*  Preserve EEPROM memory through the Chip Erase cycle; [EESAVE=1] (unchecked)
*  Watch-dog Timer always on; [WDTON=1] (unchecked)
*  Serial program downloading (SPI) enabled; [SPIEN=0] (checked)
*  Debug Wire enable; [DWEN=1] (unchecked)
*  Reset Disabled (Enable PC6 as i/o pin); [RSTDISBL=1] (unchecked=enabled)
*  Brown out detection level at VCC=2.7V [BODLEVEL=101] (mark BODLEVEL1 only)

Here you see Optiboot in action!

You can set fuse to match bootloader size:

* For 512B bootloader:`-U efuse:w:0xfd:m -U hfuse:w:0xde:m -U lfuse:w:0xff:m`
* For 4KiB bootloade: `-U efuse:w:0xfd:m -U hfuse:w:0xd8:m -U lfuse:w:0xff:m`

## Serial Uploader

Use `dfu-programmer` (Linux/Mac), `FLIP` (Windows) to program via Serial connection with help of the bootloader code.
Newer `avrdude` seems to support serial upload with help of the bootloader code, too.



