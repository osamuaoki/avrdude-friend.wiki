# Hints for AVR GCC

<!---
vim: tw=74 ai ts=4 sts=4 expandtab:
-->


AVR GCC is based on older GCC 4.  Thus it is a separate package from the
standard Debian GCC.  It also comes with some hardware specific support
files.

## Essentials software to install

### From Debian

* avrdude
* avr-libc
* binutils-avr
* gcc-avr
* gdb-avr
* dfu-programmer

### Local package

* HID Host Controller Application:
    * `teensy_bootloader_cli` from pjrc.com
    * `hid_bootloader_cli` from LUFA
    * `teensy_loader_cli` modified https://github.com/osamuaoki/teensy_loader_cli

## AVR specific header files

It's reside in `/usr/lib/avr/include/`.

### Hardware relared header file contents:

* `#include <avr/iom32u4.h>`  ATmega32U4
    * include via `#include <avr/io.h>` --- At least this is needed!
* `#include <avr/sfr_defs.h>` AVR system register access
* `#include <util/twi.h>`     TWI access

Many backward compatibility header files.

## AVR specifics

`double` is only 32 bits wide and implemented in the same way as float

### Bit operation

```
#define     _BV(bit)   (1 << (bit))
```

### PIN

* Port B (PB7..PB0)
* Port C (PC7,PC6)
* Port D (PD7..PD0)
* Port E (PE6,PE2)
* Port F (PF7..PF4, PF1,PF0)

### SREG: Status Register

SREG macro stands for the status register for AVR Arithmetic Logical Unit
(ALU).  This needs to be saved and restored for interrupt handling
routine.

* Bit 7 – I: Global Interrupt Enable
* Bit 6 – T: Bit Copy Storage
* Bit 5 – H: Half Carry Flag
* Bit 4 – S: Sign Bit, S = N (+) V
* Bit 3 – V: Two’s Complement Overflow Flag
* Bit 2 – N: Negative Flag
* Bit 1 – Z: Zero Flag
* Bit 0 – C: Carry Flag

### AVR memories (ATmega32U4)

The lowest addresses in the program memory space are by default defined as
the Reset and Interrupt Vectors.

1 WORD == 2 bytes

AVR instructions are 16 or 32 bits wide, the Flash is organized as 16K x
16.

```
Flash Size   Page Size   PCWORD    No. of Pages PCPAGE    PCMSB
16K words     64 words   PC[5:0]   256          PC[13:6]  13
32K bytes    128 bytes

EEPROM Size  Page Size   PCWORD    No. of Pages PCPAGE    EEAMSB
1KB          4 bytes     EEA[1:0]  256          EEA[9:2]  9

ISRAM Size
2.5 KB
```

#### FLASH

```
0x0000             Flash start (32KB)
                   Application section
                   ----------
                   Boot section
0x7FFF (in byte)   Flash end
```

Access with `<avr/pgmspace.h>`: Program Space Utilities such as `pgm_*` functions

#### SRAM Data Memory

```
0x0000             32 16-bit registers start (32B)
                   R0
                   R1
                   R2
                   ...
                   R26 = XL
                   R27 = XH
                   R28 = YL
                   R29 = YH
                   R30 = ZL
                   R31 = ZH
0x001F             32 registers end

0x0020             I/O register start (64B)
0x005F             I/O register end

0x0060             ext I/O register start (160B)
0x00FF             ext I/O register end

0x0100             ISRAM start (internal SRAM) (2.5 KB)
0x0AFF             ISRAM end
```

Access with `<avr/sfr_defs.h>`: Special function registers.
The real definitions for ATmega32U4 is in `<avr/iom32u4.h>`.

#### EEPROM

```
0x0000             EEPROM start (1KB)
0x03FF             EEPROM end
```

* The EEPROM Address Register – EEARH and EEARL
* The EEPROM Data Register – EEDR
* The EEPROM Control Register – EECR
    * Bits 5, 4 – EEPM1 and EEPM0: EEPROM Programming Mode Bits
    * Bit 3 – EERIE: EEPROM Ready Interrupt Enable
    * Bit 2 – EEMPE: EEPROM Master Programming Enable
    * Bit 1 – EEPE: EEPROM Programming Enable
    * Bit 0 – EERE: EEPROM Read Enable

Access with `<avr/eeprom.h>`: EEPROM handling such as `eeprom_*` functions

#### FUSE

See `<avr/fuse.h>`: Fuse Support 

Include `<avr/fuse.h>` to include `<avr/iom32u4.h>` for ATmega32U4.

* “1” means unprogrammed
* “0” means programmed.


#### Signature Bytes of ATmega32U4

1. 0x000: 0x1E (indicates manufactured by Atmel).
2. 0x001: 0x95 (indicates 32KB Flash memory).
3. 0x002: 0x87 (indicates ATmega32U4 device).

#### interrupt

ISR: interrupt service routine

#### Register Layout

* R0: call-used, not-explicitly-exposed-to-compiler, preserve
* R1: call-saved, implicit, preserve, start ISR by setting R1 to 0
* R2-R17: call-saved
* R18-R27: call-used (or clobbered)
* R28, R29: call-saved
* R30, R31: call-useed


ATmega32U4: BOOTSZ(1:0)
```
1 1            256W =  512B
1 0            512W = 1024B 
0 1           1024W = 2048B
0 0           2048W = 4096B
```
AT90USB128x: BOOTSZ(1:0)
```
1 1            512W = 1024B 
1 0           1024W = 2048B
0 1           2048W = 4096B
0 0           4096W = 8192B
```
