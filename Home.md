# AVR resources

### Programming approaches

AVR chips can be programmed in 3 ways:

*  SPI (Serial Peripheral Interface) connection to ISP (In System Programmer)
    * Host program: avrdude
    * hardware (ISP):
        * FT232 based ISP (My toy) http://goofing-with-computer.blogspot.jp/2014/09/ft-232r.html
        * Arduino based ISP (The best known method) https://www.arduino.cc/en/Tutorial/ArduinoISP running ISP sketch https://github.com/rsbohn/arduinoisp
* Serial line connection
    * Host program: dfu-programmer or teensy_loader_cli
    * Requires bootloader code on chip
* High voltage programming -- last resort for bricked EEPROM chips
    * Host program: avrdude http://www.atmel.com/webdoc/stk500/stk500.highVoltageProgramming.html
    * Hardware (ISP): ARDUINO UNO based http://mightyohm.com/blog/2008/09/arduino-based-avr-high-voltage-programmer/

### Programming EPROM (Fuse)

## Programming AVRs

Flash contains 2 types of data:

* bootloader
* user program

EEPROM contains persistent chip states and it is called fuse.

Fuse calculator:

* http://www.engbedded.com/fusecalc/

AVR's bootloader starts the user program upon power on.

AVR's bootloader can read the data via serial/USB to update the user program upon reset. -- DFU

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
```

1 word = 2 byte

<!> Size needs to be verified with bin file.

### Serial AVRs

* ATmega164p                    Flash 16KiB
* ATmega328p                    Flash 32KiB

Bootloader:

* 2KiB:  Standard stk500 and old arduino (Bare chip comes with this)
* 512B:  Optiboot used by the new arduino uno

Both of these are available in the arduino package

For Arduino Uno with 32KiB:

* 4KiB firmware: -U lfuse:w:0xff:m -U hfuse:w:0xde:m -U efuse:w:0xff:m (UNO)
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

* 2KiB firmware: -U lfuse:w:0x62:m -U hfuse:w:0xdb:m -U efuse:w:0xff:m ?
* 1KiB firmware: -U lfuse:w:0x62:m -U hfuse:w:0xdd:m -U efuse:w:0xff:m ?
* 512B firmware: -U lfuse:w:0x62:m -U hfuse:w:0xdf:m -U efuse:w:0xff:m

Use Uploader: dfu-programmer (Linux/Mac), FLIP (Windows)

### USB AVRs

* ATmega32u4 (Teensy, Leonardo) Flash 32KiB
* ATmega8u2  (Uno serial)       Flash  8KiB

Bootloader:

*  4KiB:  Atmel DFU (Bare chip comes with this) (closed source)
    * Uploader: dfu-programmer (Linux/Mac), FLIP (Windows)
*  4KiB:  Leonardo DFU (Catarina?)
    * Uploader: dfu-programmer (Linux/Mac), FLIP (Windows)
*  4KiB?:  LUFA HID (http://www.fourwalledcubicle.com/LUFA.php)
    * Uploader: hid_bootloader_cli (Teensy Modified)
*  4KiB?:  LUFA DFU (http://www.fourwalledcubicle.com/LUFA.php)
    * Uploader: dfu-programmer (Linux/Mac), FLIP (Windows)
*  ?KiB?:  LUFA CDC (http://www.fourwalledcubicle.com/LUFA.php)
    * Works with avrdude??? (USB communications device class)
*  512B:  Teensy (striped down firmware, proprietary)
    * Uploader: Teensy CLI
*  512B:  nanoBoot (teensy compatible GPL3 firmware, https://github.com/volium/nanoBoot )
    * Uploader: Teensy CLI (?)

Teensy default:

* MSB 11011111 DF 512 bytes, $3F00, CLK/8, SUT1, using HWB
* LSB 01011111 5F External clk, 8-16MHz 
* EXT 11110100 F4 2.4V BOD, HWBE

Defaults:

For 32KiB chip: (JTAG enabled)

* 4KiB firmware: -U lfuse:w:0x5e:m -U hfuse:w:0x99:m -U efuse:w:0xf3:m
* 512B firmware: -U lfuse:w:0x5e:m -U hfuse:w:0x9f:m -U efuse:w:0xf3:m

For 8KiB chip:

* 4KiB firmware: -U lfuse:w:0x5e:m -U hfuse:w:0xd9:m -U efuse:w:0xf4:m
* 512B firmware: -U lfuse:w:0x5e:m -U hfuse:w:0xdf:m -U efuse:w:0xf4:m

NOTE: V-USB means software emulated USB on non-hardware-USB capability chip. https://deskthority.net/workshop-f7/bootloaders-t7608.html

#### LUFA resources

* WEB: http://fourwalledcubicle.com/LUFA.php
    * GIT: https://github.com/abcminiuser/lufa
* Tutorial: http://fourwalledcubicle.com/AVRArticles.php
    * GIT: https://github.com/abcminiuser/avr-tutorials

hid_bootloader_cli in LUFA is modified Teensy CLI.  This should be good drop in replacement (except for ARM based teensy 3 support etc.)

"Let’s shorten the bootloader time of the Leonardo/Micro/Esplora": http://www.leonardomiliani.com/en/2013/accorciamo-i-tempi-del-bootloader-della-leonardomicroesplora/

### Uploader on the host PC

Flash needs to be updated by uploader program on the host PC via serial/USB.

* dfu-programmer -- standard DFU firmware  (2KiB)
* teensy_loader_cli -- for teensy firmware (512B)
    * Need libusb-dev to compile
        * https://www.pjrc.com/teensy/loader_cli.html
        * https://github.com/PaulStoffregen/teensy_loader_cli

See [Teensy](wiki/Teensy) for pin connection of teensy.

## Arduino basics

You need to install arduino from the Debian repository or from upstream, source using "ant dist" as described in https://www.arduino.cc/en/Guide/Linux .

Debian packaging is still in very old version.  This is because there are non-free problem etc.

### Sketch file extension

* .pde   --- old extension (00 series)
* .ino   --- new extension (1.0- series)

### Sketch --> C/C++

Arduino sketches are made of at least 3 parts:

* Constant definition for the hardware configuration
* `setup` function for the initial action
* `loop` function for the main activity

Blink Sketch for LED on PIN 13:

```
#define LED_PIN 13

void setup () {
    pinMode (LED_PIN, OUTPUT);
}

void loop () {
    digitalWrite (LED_PIN, HIGH);
    delay (1000);
    digitalWrite (LED_PIN, LOW);
    delay (1000);
}
```

*** Following needs to be checked for 1.5-1.8 ***

This is missing `main` function as a normal C/C++ program.  For this, `/usr/share/arduino/hardware/arduino/avr/cores/arduino/main.cc` is appended.

Also the arduino specific libraries needs to be included to compile. Here, `/usr/share/arduino/hardware/arduino/avr/cores/arduino/Arduino.h` is included.

So actual program becomes more like (there are more details) and can be compiled as executable:

```
#include "Arduino.h"
#define LED_PIN 13

void setup () {
    pinMode (LED_PIN, OUTPUT);     
}

void loop () {
    digitalWrite (LED_PIN, HIGH);  
    delay (1000);
    digitalWrite (LED_PIN, LOW);   
    delay (1000);
}

int main(void)
{
    init();
    setup();
    for (;;)
        loop();
#       if (serialEventRun) serialEventRun();
    return 0;
}

```

Let's call this as `blink.c`.

Build is done via more like:

```
all: blink.hex blink.bin

%.elf: %.c
        $(CC) $(ALL_CFLAGS) $^ --output $@ $(LDFLAGS)

%.bin: %.elf
        $(OBJCOPY) -O binary -R .eeprom -R .fuse -R .lock $< $@

%.hex: %.elf
        $(OBJCOPY) -O ihex -R .eeprom -R .fuse -R .lock $< $@

```

Please note use of `-R` = `--remove-section` options.

In reality, the sketch is written in C++ using C API (`extern "C"`) and mostly classic C style coding. The most visible C++ feature is its use of String class.

`WString.h` is the base for its C++ style text handling.

## AVR programming basics

Although Arduino sketch examples are handy for starting a new project, it is a bit too convoluted.

You can build AVR binary without Arduino infrastructure.

You can create the development platform with standard Debian packages:

*   avr-libc
*   binutils-avr
*   gcc-avr
*   gdb-avr
*   avrdude

The special cross compiling tool chain uses libraries found in `/usr/lib/avr/include`.  Some hardware specific libraries are available in `avr/*` there.

The bootloader upload tools may be needed to get the firmware installed:  dfu-programmer or teensy_installer_cli


