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

### Serial AVRs

* ATmega164p                    Flash 16KiB
* ATmega328p                    Flash 32KiB

Bootloader:

* 2KiB:  Standard stk500 and old arduino (Bare chip comes with this)
* 512B:  Optiboot used by the new arduino uno

Both of these are available in the arduino package

For 32KiB chip:
2KiB firmware: -U lfuse:w:0x62:m -U hfuse:w:0xd9:m -U efuse:w:0xff:m
512B firmware: -U lfuse:w:0x62:m -U hfuse:w:0xdd:m -U efuse:w:0xff:m

### USB AVRs

* ATmega32u4 (Teensy, Leonardo) Flash 32KiB
* ATmega8u2  (Uno serial)       Flash  8KiB

Bootloader:

*  2KiB:  DFU (Bare chip comes with this) (provided by arduino package)
*  ?KiB??:  LUFA CDC/DFU/HID (http://www.fourwalledcubicle.com/LUFA.php)
*  512B:  Teensy (striped down firmware, proprietary)
*  512B:  nanoBoot (teensy compatible GPL3 firmware, https://github.com/volium/nanoBoot )

For 32KiB chip: (JTAG enabled)

* 2KiB firmware: -U lfuse:w:0x5e:m -U hfuse:w:0x99:m -U efuse:w:0xf3:m
* 512B firmware: -U lfuse:w:0x5e:m -U hfuse:w:0x9d:m -U efuse:w:0xf3:m

For 8KiB chip:

* 2KiB firmware: -U lfuse:w:0x5e:m -U hfuse:w:0xd9:m -U efuse:w:0xf4:m
* 512B firmware: -U lfuse:w:0x5e:m -U hfuse:w:0xdd:m -U efuse:w:0xf4:m

### Uploader on the host PC

Flash needs to be updated by uploader program on the host PC via serial/USB.

* dfu-programmer -- standard DFU firmware  (2KiB)
* teensy_loader_cli -- for teensy firmware (512B)
    * Need libusb-dev to compile
        * https://www.pjrc.com/teensy/loader_cli.html
        * https://github.com/PaulStoffregen/teensy_loader_cli

## Dev env.

Standard Debian packages:

*   avr-libc
*   binutils-avr
*   gcc-avr
*   gdb-avr
*   avrdude

Upstream (non-free contaminated but Debian arduino is lagging):

*   arduino
*   teensy related

## Arduino sketch basics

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

This is missing `main` function as a normal C/C++ program.  For this,
/usr/share/arduino/hardware/arduino/avr/cores/arduino/main.cc is appended.

Also the arduino specific libraries needs to be included to compile.
/usr/share/arduino/hardware/arduino/avr/cores/arduino/Arduino.h is included.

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
        if (serialEventRun) serialEventRun();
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


