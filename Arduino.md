# AVR resources for Serial AVR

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

Hardware USB enabled AVR chips can be programmed in 3 ways:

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

## Programming EEPROM (Fuse)

Fuse calculator:

* http://www.engbedded.com/fusecalc/

## Bootloader:

*  4KiB:  Atmel stk500 bootloader
*  4KiB:  Old Arduino  bootloader
*  512B:  optiBoot

For Arduino Uno with 32KiB (optiboot):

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

Use Uploader: dfu-programmer (Linux/Mac), FLIP (Windows)



## Arduino basics

You need to install arduino from the Debian repository or from upstream, source using "ant dist" as described in https://www.arduino.cc/en/Guide/Linux .

Debian packaging is still in very old version.  This is because there are non-free problem etc.

### Sketch file extension

* .pde   --- old extension (00 series)
* .ino   --- new extension (1.0- series)

### Sketch --> C/C++

See https://www.arduino.cc/en/Hacking/BuildProcess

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

The bootloader upload tools may be needed to get the firmware installed:
dfu-programmer or teensy_installer_cli (Some of these may need to be
compiled)


