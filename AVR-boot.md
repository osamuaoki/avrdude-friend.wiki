# Bootloader


```
        Atmega32u4           At90USB1286
Memory    32 KB                128 KB
        8000 B               20000 B
        7FFF B               1FFFF B

Page     128 B                 256 B

Protected
          32 pages             32 pages
           4 KB                 8 KB

Bootloader size choice
         512                 1024
	1024                 2048
	2048                 4096
	4096                 8192
```

Let's check program sizes with:

```
 $ avr-size --target=ihex */*.hex
```
## LUFA Bootloaders

* https://github.com/abcminiuser/lufa/tree/master/Bootloaders
   * CDC DFU HID Printer -- fit into 4 KB
   * MassStorage         -- fit into 8 KB (only for AT90USB1286/7)

```
AT90USB1287   8MHz (baseline)
   text	   data	    bss	    dec	    hex	filename
      0	   3858	      0	   3858	    f12	CDC/BootloaderCDC.hex
      0	   3904	      0	   3904	    f40	DFU/BootloaderDFU.hex
      0	   2124	      0	   2124	    84c	HID/BootloaderHID.hex
      0	   5820	      0	   5820	   16bc	MassStorage/BootloaderMassStorage.hex
      0	   3796	      0	   3796	    ed4	Printer/BootloaderPrinter.hex

AT90USB1287  16MHz
   text	   data	    bss	    dec	    hex	filename
      0	   3858	      0	   3858	    f12	CDC/BootloaderCDC.hex
      0	   3904	      0	   3904	    f40	DFU/BootloaderDFU.hex
      0	   2124	      0	   2124	    84c	HID/BootloaderHID.hex


ATmega32U4   16MHz
   text	   data	    bss	    dec	    hex	filename
      0	   3906	      0	   3906	    f42	CDC/BootloaderCDC.hex
      0	   3972	      0	   3972	    f84	DFU/BootloaderDFU.hex
      0	   2108	      0	   2108	    83c	HID/BootloaderHID.hex
      0	   5760	      0	   5760	   1680	MassStorage/BootloaderMassStorage.hex
      0	   3722	      0	   3722	    e8a	Printer/BootloaderPrinter.hex
```

Here, clock difference caused no difference

## QMK bootloaders

* https://github.com/qmk/qmk_firmware/tree/master/util

Thus is essentially CDC

*  atmega16u4, atmega32a, atmega32u4 -- fit into 4 KB
*  at90usb128x                       -- fit into 8 KB

```
   text	   data	    bss	    dec	    hex	filename
      0	   4421	      0	   4421	   1145	bootloader_at90usb128x_1_0_1.hex
      0	   4032	      0	   4032	    fc0	bootloader_atmega16u4_1_0_1.hex
      0	   2422	      0	   2422	    976	bootloader_atmega32a_1_0_0.hex
      0	   3948	      0	   3948	    f6c	bootloader_atmega32u4_1_0_0.hex
```

## QMK ISP application

* https://github.com/qmk/qmk_firmware/tree/master/util
```
      0	   5756	      0	   5756	   167c	pro_micro_ISP_B6_10.hex
      0	   5724	      0	   5724	   165c	teensy_2.0_ISP_B0.hex
```
## Atmel DFU Bootloaders

* In: http://ww1.microchip.com/downloads/en/DeviceDoc/megaUSB_DFU_Bootloaders.zip

```
   text	   data	    bss	    dec	    hex	filename
      0	   4421	      0	   4421	   1145	at90usb128-bl-usb-1_0_1.hex
      0	   3630	      0	   3630	    e2e	at90usb162-bl-usb-1_0_5.hex
      0	   3932	      0	   3932	    f5c	at90usb64-bl-usb-1_0_0.hex
      0	   3628	      0	   3628	    e2c	at90usb82-bl-usb-1_0_5.hex
      0	   4032	      0	   4032	    fc0	ATMega16U4-usbdevice_dfu-1_0_1.hex
      0	   3948	      0	   3948	    f6c	ATMega32U4-usbdevice_dfu-1_0_0.hex
```
## nanoBoot HID bootloader

For ATMega32U4

* https://github.com/volium/nanoBoot --- upstream

```
   text	   data	    bss	    dec	    hex	filename
      0	    508	      0	    508	    1fc	nanoBoot.hex
```

* https://github.com/osamuaoki/nanoBoot/tree/devel/result (nanoBoot.hex) (CKDIV8 tolerating)
```
Program:     512 bytes (1.6% Full)
```

## Arduino

```
ArduinoCore-avr/bootloaders
   text	   data	    bss	    dec	    hex	filename
      0	    936	      0	    936	    3a8	atmega8/ATmegaBOOT.hex
      0	   1002	      0	   1002	    3ea	atmega8/ATmegaBOOT-prod-firmware-2009-11-07.hex
      0	   3862	      0	   3862	    f16	atmega/ATmegaBOOT_168_atmega1280.hex
      0	   1950	      0	   1950	    79e	atmega/ATmegaBOOT_168_atmega328.hex
      0	   1932	      0	   1932	    78c	atmega/ATmegaBOOT_168_atmega328_pro_8MHz.hex
      0	   1958	      0	   1958	    7a6	atmega/ATmegaBOOT_168_diecimila.hex
      0	   1702	      0	   1702	    6a6	atmega/ATmegaBOOT_168_ng.hex
      0	   1968	      0	   1968	    7b0	atmega/ATmegaBOOT_168_pro_8MHz.hex
      0	   2534	      0	   2534	    9e6	bt/ATmegaBOOT_168_atmega328_bt.hex
      0	   1890	      0	   1890	    762	bt/ATmegaBOOT_168.hex
      0	   4082	      0	   4082	    ff2	caterina-Arduino_Robot/Caterina-Robot-Control.hex
      0	   4082	      0	   4082	    ff2	caterina-Arduino_Robot/Caterina-Robot-Motor.hex
      0	   3972	      0	   3972	    f84	caterina/Caterina-Circuitplay32u4.hex
      0	  32730	      0	  32730	   7fda	caterina/Caterina-Esplora.hex
      0	   3946	      0	   3946	    f6a	caterina/Caterina-Industrial101.hex
      0	   3942	      0	   3942	    f66	caterina/Caterina-LeonardoEthernet.hex
      0	  32730	      0	  32730	   7fda	caterina/Caterina-Leonardo.hex
      0	   3932	      0	   3932	    f5c	caterina/Caterina-LininoOne.hex
      0	  32730	      0	  32730	   7fda	caterina/Caterina-Micro.hex
      0	  32748	      0	  32748	   7fec	caterina/Caterina-Yun.hex
      0	   3946	      0	   3946	    f6a	caterina/Caterina-YunMini.hex
      0	   4076	      0	   4076	    fec	caterina/Caterina-Yun-noblink.hex
      0	  32730	      0	  32730	   7fda	caterina/Esplora-prod-firmware-2012-12-10.hex
      0	  32722	      0	  32722	   7fd2	caterina/Leonardo-prod-firmware-2012-04-26.hex
      0	  32730	      0	  32730	   7fda	caterina/Leonardo-prod-firmware-2012-12-10.hex
      0	   4090	      0	   4090	    ffa	caterina-LilyPadUSB/Caterina-LilyPadUSB.hex
      0	  32722	      0	  32722	   7fd2	caterina/Micro-prod-firmware-2012-11-23.hex
      0	  32730	      0	  32730	   7fda	caterina/Micro-prod-firmware-2012-12-10.hex
      0	   2864	      0	   2864	    b30	gemma/gemma_v1.hex
      0	   1818	      0	   1818	    71a	lilypad/LilyPadBOOT_168.hex
      0	    502	      0	    502	    1f6	optiboot/optiboot_atmega168.hex
      0	    502	      0	    502	    1f6	optiboot/optiboot_atmega328.hex
      0	    492	      0	    492	    1ec	optiboot/optiboot_atmega328-Mini.hex
      0	    482	      0	    482	    1e2	optiboot/optiboot_atmega8.hex
      0	   8154	      0	   8154	   1fda	stk500v2/Mega2560-prod-firmware-2011-06-29.hex
      0	   7454	      0	   7454	   1d1e	stk500v2/stk500boot_v2_mega2560.hex
```

Although, small optiboot (it into 512B) for atmega328 etc. exists, caterina for
atmega32u4 seems to be either 32KB full image or 4KB image.


## adafruit

* https://github.com/adafruit/Caterina-Bootloader.git

```
   text	   data	    bss	    dec	    hex	filename
      0	   3950	      0	   3950	    f6e	Caterina-BluefruitMicro8.hex
      0	   4034	      0	   4034	    fc2	Caterina-CircuitPlay.hex
      0	  32730	      0	  32730	   7fda	Caterina-Esplora.hex
      0	   4040	      0	   4040	    fc8	Caterina-Feather32u4.hex
      0	   4054	      0	   4054	    fd6	Caterina-Flora8.hex
      0	   4058	      0	   4058	    fda	Caterina-Genuino-Micro.hex
      0	  32730	      0	  32730	   7fda	Caterina-Leonardo.hex
      0	  32730	      0	  32730	   7fda	Caterina-Micro.hex
      0	  32748	      0	  32748	   7fec	Caterina-Yun.hex
      0	   4076	      0	   4076	    fec	Caterina-Yun-noblink.hex
      0	  32730	      0	  32730	   7fda	Esplora-prod-firmware-2012-12-10.hex
      0	  32722	      0	  32722	   7fd2	Leonardo-prod-firmware-2012-04-26.hex
      0	  32730	      0	  32730	   7fda	Leonardo-prod-firmware-2012-12-10.hex
      0	  32722	      0	  32722	   7fd2	Micro-prod-firmware-2012-11-23.hex
      0	  32730	      0	  32730	   7fda	Micro-prod-firmware-2012-12-10.hex
```

* https://github.com/sparkfun/Arduino_Boards.git
    * sparkfun/avr/bootloaders/caterina

```
   text	   data	    bss	    dec	    hex	filename
      0	   4086	      0	   4086	    ff6	Caterina-fio.hex
      0	   4090	      0	   4090	    ffa	Caterina.hex
      0	   4086	      0	   4086	    ff6	Caterina-lilypadusb.hex
      0	   4086	      0	   4086	    ff6	Caterina-lilypadusbplus.hex
      0	   4090	      0	   4090	    ffa	Caterina-makey.hex
      0	   4090	      0	   4090	    ffa	Caterina-minibench.hex
      0	   4090	      0	   4090	    ffa	Caterina-promicro16.hex
      0	   4086	      0	   4086	    ff6	Caterina-promicro8.hex
      0	   3940	      0	   3940	    f64	Caterina-qduinomini.hex
      0	   4090	      0	   4090	    ffa	Caterina-wiflyin.hex
```

## Bootloader Differences

* https://docs.qmk.fm/#/newbs_flashing
* https://cdn.sparkfun.com/datasheets/Dev/Arduino/Boards/32U4Note.pdf
* https://ehbtj.com/electronics/arduino-leonardo-speed-up-boot-time/
* https://www.pololu.com/docs/0J61/9

 --> Caterina is 4KB CDC bootloader for ATmega32u4


