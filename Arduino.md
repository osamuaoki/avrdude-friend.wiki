# Arduino development resources

<!--- vim: tw=74 ai ts=4 sts=4 expandtab: -->

## Historical context

The Debian package for the arduino package has been in the relatively old
version (1.05).  The DFSG compliance of the support libraries for some ARM
based systems seems to be one of the root cause for this problem.

The patch for the teensy support is based on the newer upstream releases
(1.0.6, 1.8.0, 1.8.1) of the arduino package.

Very old (pre 1.0) version of the arduino package used to use `*.pde` for
its sketch file name.  Now, the newer (post 1.0) arduino package uses
`*.ino` for its sketch file name.

The schism of code base between [arduino.cc](https://www.arduino.cc) and
[arduino.org](http://www.arduino.org) has been resolved from 1.8.*.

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
dfu-programmer.

## Sketch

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

Sketch is the program source code written in the [arduino
language](https://www.arduino.cc/en/Reference/StringObject) for the arduino system:

* Sketch is a C++ code snippet disguised as a C code, and
* Sketch is linked to the libraries written as `extern C` except for the String class.
* Sketch must provide `setup()` and `loop()` functions.

The arduino IDE system compiles the user provided sketch while it provides
the `main()` function in the `main.cpp` file behind the user.  The
`main.cpp` file is essentially: 

```
include <Arduino.h>
int main(void)
{
        init();
        setup();

        for (;;) {
                loop();
        }
        return 0;
}
```
(Here, the optional serial event handling and the hardware USB
initialization are skipped)

The `main.cpp` is found at:

* `Arduino/hardware/arduino/avr/cores/arduino/main.cpp` (git, version: 1.8.*)
* `/usr/share/arduino/hardware/arduino/cores/arduino/main.cpp` (system, version 1.0.5)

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

## Examples

The examples are found in:

* `Arduino/build/shared/examples` (git)
* `/usr/share/doc/arduino-core/examples` (system)


