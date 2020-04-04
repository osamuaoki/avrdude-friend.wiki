# AVR FUSE

<!---
vim: tw=74 ai ts=4 sts=4 expandtab:
-->

Here are memos on AVR fuse settings.

## EEPROM (Fuse)

Fuse calculator:

* http://www.engbedded.com/fusecalc/ (no lock)
* http://eleccelerator.com/fusecalc/fusecalc.php (with lock)


* " " = 1b (default, un-activated)
* "X" = 0b (set, activated)

## ATmega328P system

TYPE        |C m328p|A 2000 |A Uno  |
------------|:-----:|:-----:|:-----:|
MCU         |m328P  |m328P  |m328P  |
------------|-------|-------|-------|
LFUSE HEX   | 62    | FF    | FF    |
L7: CKDIV8  | X     |       |       |
L6: CKOUT   |       |       |       |
L5: SUT1    |       |       |       |
L4: SUT0    | X     |       |       |
L3: CKSEL3  | X     |       |       |
L2: CKSEL2  | X     |       |       |
L1: CKSEL1  |       |       |       |
L0: CKSEL0  | X     |       |       |
CK          | Int/8M|Xtl/16M|Xtl/16M|
------------|-------|-------|-------|
HFUSE HEX   | D9    | DA    | DE    |
H7: RSTDISBL|       |       |       |
H7: OCDEN   | -     | -     | -     |
H6: DWEN    |       |       |       |
H6: JTAGEN  | -     | -     | -     |
H5: SPIEN   | X     | X     | X     |
H4: WDTON   |       |       |       |
H3: EESAVE  |       |       |       |
H2: BOOTSZ1 | X     | X     |       |
H1: BOOTSZ0 | X     |       |       |
BOOT SIZE   |4K     |2K     |512    |
BOOT ADDR   |   3800|   3C00|   3F00|
H0: BOOTRST |       | X     | X     |
------------|-------|-------|-------|
EFUSE HEX   | FF    | FD    | FD    |
E7:         |       |       |       |
E6:         |       |       |       |
E5:         |       |       |       |
E4:         |       |       |       |
E3: HWBE *  | -     | -     | -     |
E2: BODLVL2 |       |       |       |
E1: BODLVL1 |       | X     | X     |
E0: BODLVL0 |       |       |       |
BOD Volt    |N/A    | 2.7V  | 2.7V  |
------------|-------|-------|-------|
HEX UNLOCK  |       | 3F    | 3F    |
HEX LOCK    |       | 0F    | 0F    |
HEX VID     | --    | --    | --    |
HEX PID     | --    | --    | --    |

## ATmega32u4 system

TYPE        |C m32u4|A Lenld|A Micro|TEENSY |T comp.|T LUFA |T nanoB|
------------|:-----:|:-----:|:-----:|:-----:|:-----:|:-----:|:-----:|
MCU         |m32u4  |m32u4  |m32u4  |m32u4  |m32u4  |m32u4  |m32u4  |
------------|-------|-------|-------|-------|-------|-------|-------|
LFUSE HEX   | 5E    | FF    | FF    | 5F    | 5F    | 5F    | 5F    |
L7: CKDIV8  | X     |       |       | X     | X     | X     | X     |
L6: CKOUT   |       |       |       |       |       |       |       |
L5: SUT1    | X     |       |       | X     | X     | X     | X     |
L4: SUT0    |       |       |       |       |       |       |       |
L3: CKSEL3  |       |       |       |       |       |       |       |
L2: CKSEL2  |       |       |       |       |       |       |       |
L1: CKSEL1  |       |       |       |       |       |       |       |
L0: CKSEL0  | X     |       |       |       |       |       |       |
CK          | Ext/8M|Xtl/16M|Xtl/16M|Xtl/16M|Xtl/16M|Xtl/16M|Xtl/16M|
------------|-------|-------|-------|-------|-------|-------|-------|
HFUSE HEX   | 99    | D8    | D8    | DF    | D9    | D9    | DF    |
H7: RSTDISBL| -     | -     | -     | -     | -     | -     | -     |
H7: OCDEN   |       |       |       |       |       |       |       |
H6: DWEN    | -     | -     | -     | -     | -     | -     | -     |
H6: JTAGEN  | X     |       |       |       |       |       |       |
H5: SPIEN   | X     | X     | X     | X     | X     | X     | X     |
H4: WDTON   |       |       |       |       |       |       |       |
H3: EESAVE  |       |       |       |       |       |       |       |
H2: BOOTSZ1 | X     | X     | X     |       | X     | X     |       |
H1: BOOTSZ0 | X     | X     | X     |       | X     | X     |       |
BOOT SIZE   |4K     |4K     |4K     |512    |4K     |4K     |512    |
BOOT ADDR   |   3800|   3800|   3800|   3F00|   3800|   3800|   3F00|
H0: BOOTRST |       | X     | X     |       |       |       |       |
------------|-------|-------|-------|-------|-------|-------|-------|
EFUSE HEX   | F3    | CB    | CB    | F4    | F5    | F5    | F5    |
E7:         |       |       |       |       |       |       |       |
E6:         |       |       |       |       |       |       |       |
E5:         |       |       |       |       |       |       |       |
E4:         |       |       |       |       |       |       |       |
E3: HWBE *  | X     |       |       | X     | X     | X     | X     |
E2: BODLVL2 | X     | X     | X     |       |       |       |       |
E1: BODLVL1 |       |       |       | X     | X     | X     | X     |
E0: BODLVL0 |       |       |       | X     |       |       |       |
BOD Volt    | 2.6V  | 2.6V  | 2.6V  | 2.4V  | 2.2V  | 2.2V  | 2.2V  |
------------|-------|-------|-------|-------|-------|-------|-------|
HEX UNLOCK  |       | 3F    | 3F    |       |       | 3F    | 3F    |
HEX LOCK    |       | 2F    | 2F    | 0F?   |       |(0F)   |(0F)   |
HEX VID     |       | 2341  | 2341  |       |       |       |       |
HEX PID     |       | 8036  | 8037  |       |       |       |       |


LOCK MAY be listed with C0:

* 0F + C0 = CF -- APPL = 1 no_SPM no_LPM / BOOT = 3 LPM SPM / MODE 1 = no_lock
* 1F + C0 = DF -- APPL = 1 no_SPM no_LPM / BOOT = 4 LPM no_SPM / MODE 1 = no_lock 
* 2F + C0 = EF -- APPL = 1 no_SPM no_LPM / BOOT = 4 no_LPM SPM / MODE 1 = no_lock
* 3F + C0 = FF -- APPL = 1 no_SPM no_LPM / BOOT = 4 no_LPM no_SPM / MODE 1 = no_lock (FREE!)

In the above:

* C m328p: ATmega328P bare chip from ATMEL
* A 2000: Atduino Duemilanove
* A UNO: Arduino Uno
* C m32u4: ATmega32u4 bare chip from ATMEL
* A Lenld: Arduino Leonaldo
* A Micro: Arduino Micro
* TEENSY: PJRC Teensy 2.0 (Genuine)
* T Comp.: Generic Teensy 2.0 compatible board as is (w/o bootloader)
* T LUFA: Generic Teensy 2.0 compatible board loaded with LUFA HID bootloader
* T nanoB: Generic Teensy 2.0 compatible board loaded with nanoBoot HID bootloader [nanoBoot 512B version](https://github.com/osamuaoki/nanoBoot)

Acronyms:

* RSTDISBL: External reset disable
* OCDEN:    ON CHIP DEBUG enable
* DWEN:     Debug wire enable
* JTAGEN:   JTAG Enabled

* HWEN: Harware reset enable (works if ~HWEN pin(33 for PE2) is also L)
    * Teensy/pro micro/micro all have their pin 33 grounded.
* BOOTRST: Strat Bootlader upon RESET
* SUT(1..0) CKSEL(3..0): Clock
    * m324p
        * 10 0010   6CLK + 65ms for int. RC
        * 11 1111  16CLK + 65ms for ext. Xtal 8MHz-
        * 01 1111  16CLK +  0ms for ext. Xtal 8MHz-
    * m32u4
        * 01 1110 258CLK + 65ms for ext. Xtal 8MHz-
        * 11 1111  16CLK + 65ms for ext. Xtal 8MHz-
        * 01 1111  16CLK +  0ms for ext. Xtal 8MHz-

## WARNINGS

* m324p must not enable DWEN to use for normal use (I only have avrisp2
but not avr-ice3!)
* m32u4 must not enable JTAGEN to use for normal use (I only have avrisp2
but not avr-ice3!)
* NEVER TURN OFF SPIEN!!!

## Memory size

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

