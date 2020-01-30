# USB AVR boards

Teensy 2.0 and 2.0++ are 8 bit AVR based USB development boards suitable
for building the HID devices as out-of-box.

Normal arduino type development boards are suitable for building the serial
devices as out-of-box.

Both of these can be reflushed with any firmware to be used anyway you want.

```
Specification   Teensy 2.0  Teensy++ 2.0 Pro micro
Processor       ATMEGA32U4  AT90USB1286  ATMEGA32U4
                8 bit AVR   8 bit AVR
                16 MHz      16 MHz
Flash Memory    32256       130048
RAM Memory      2560        8192
EEPROM          1024        4096
I/O             25, 5 Volt  46, 5 Volt
Analog In       12          8
PWM             7           9
UART,I2C,SPI    1,1,1       1,1,1
Firmware        HID         HID          Serial
```

TOP VIEW with ATmega32U4 pin name assignment on the Teensy

```
                                      MINI
ARDUINO                               USB                                                   (right)
24(INTE)                    	+---+-----+---+                             ARDUINO         ERGODOX
    	Interior            GND |*  |     |  *|Vcc              Interior      +5V
0   	PE6         SS      PB0 |*  |     |  *|PF0  ADC0        AREF        21 A0           R5
1   	AIN0        SCLK    PB1 |*  |     |  *|PF1  ADC1          |         20 A1           R4
2   	INT6        MOSI    PB2 |*  +-----+  *|PF4  ADC4          |         19 A2           R3
3   	  +->       MISO    PB3 |*  *     *  *|PF5  ADC5        <-+         18 A3           R2
4   	RTS OC1C    OC0A    PB7 |*           *|PF6  ADC6                    17 A4           R1
5   	SCL OC0B    INT0    PD0 |*           *|PF7  ADC7                    16 A5           R0
6   	SDA         INT1    PD1 |*           *|PB6  ADC13   OC1B    OC4B    15 A6  (PWM)    LED2
7   	RXD1        INT2    PD2 |*           *|PB5  ADC12   OC1A    ~OC4B   14 A7  (PWM)    LED1
8   	TXD1        INT3    PD3 |*           *|PB4  ADC11                   13 A8           (VCC)
9   	~OC4A       OC3A    PC6 |*           *|PD7  ADC10   T0      OC4D    12 A9  (PWM)    (OPEN)
10  	OC4A        ICP3    PC7 |* * * * * * *|PD6  ADC9    T1      ~OC4D   11 A10 (LED)    (GND)
    	                        +-------------+
    	                           ^ ^ ^ ^ ^
    	CTS         XCK1    PD5 ---+ | | | +---PD4  ADC8    ICP1                            (OPEN)
    	VCC -------------------------+ | |
    	GND ---------------------------+ |
    	RST -----------------------------+
```

Connecting from ISP(6 pin)

```
      ISP         Teensy 2.0
 Connector        counter clockwise (top view)
                  1 is left of mini-USB 12+5+12 (2 inter)
MISO    1         5   MISO      PB3
VCC     2         29  VCC       VCC
SCK     3         3   SCK       PB1
MOSI    4         4   MOSI      PB2
RESET   5         16　RESET     RST
GND     6         1   GND       GND


        ISP TOP VIEW
(RED lined flat cable aligns with 1-2)
          +---+
   MISO   |1 2| VCC
   SCK   [ 3 4| MOSI
   RESET  |5 6| GND
          +---+
```

You can use [AVR ISP mk2](https://www.google.com/search?&q=avr+isp+mkii) or [Arduino Uno R3 with ISP firmware](https://www.arduino.cc/en/tutorial/arduinoISP) to write program via ISP. 

Alternatively, TTL232R may be used as ISP with bit bang mode. http://goofing-with-computer.blogspot.jp/2014/09/ft-232r.html (This is not using TTL232R in its normal use of converting USB to TTL level RS232.)

```
TTL-232R ISP    ICPS            Teensy 2.0 
GND 1 Black  -> GND   (6 pin)   1   GND       GND
CTS 2 Brown  -> MOSI  (4 pin)   4   MOSI      PB2
VCC 3 Red    -> VCC   (2 pin)   29  VCC       VCC
TXD 4 Orange -> RESET (5 pin)   16　RESET     RST
RXD 5 Yellow -> SCK   (3 pin)   3   SCK       PB1
RTS 6 Green  -> MISO  (1 pin)   5   MISO      PB3
```
## ISP

Hardware SPI based Flash programming access are referred in 3 ways, confusing but the same things:

* In-system programming (ISP) -- AVR terminology
* In-Circuit Serial Programming (ICSP) -- Arduino board header
* Serial peripheral interface (SPI) -- Interface hardware

Here SPI (serial peripheral interface) is used ti connect peripheral including serial NOR Flash memory:

*   MOSI        =   Master Out  /   Slave In
*   MISO        =   Master In   /   Slave Out
*   SCK/SCLK    =  serial clock

## I2C IO expander

MCP23018 usage  for ERGODOX (left side):

```
           ERGODOX
0   PB0<-->C-7
1   PB1<-->C-8
2   PB2<-->C-9
3   PB3<-->C-A
4   PB7<-->PWM<-->LED3
5   PD0<-->SCL(pull-up 2k2ogm)<-->MCP23018 SCL
6   PD1<-->SDA(pull-up 2k2ogm)<-->MCP23018 SDA
7   PD2<-->C-B
8   PD3<-->C-C
9   PC6<-->C-D

MCP23018 4 wire conn.
R0-R5,C-0 - C-6

```
MCP23017 is chaper alternative.  I2C speed is limitted by ATmega32u4.


# Reference

ATmega32u4
* http://www.atmel.com/Images/Atmel-7766-8-bit-AVR-ATmega16U4-32U4_Datasheet.pdf
* https://www.arduino.cc/en/Hacking/PinMapping32u4

ARDUINO MICRO
* https://www.arduino.cc/en/Main/ArduinoBoardMicro
* https://www.arduino.cc/en/uploads/Main/ArduinoMicro_Pinout3.png

PRO MICRO
* https://cdn.sparkfun.com/datasheets/Dev/Arduino/Boards/ProMicro16MHzv1.pdf
* https://www.sparkfun.com/products/12640 (5.0V)
* https://www.sparkfun.com/products/12587 (3.3V)
* https://github.com/sparkfun/Pro_Micro

Teensy
* https://www.pjrc.com/teensy/pinout.html


