# Programming AVRs

AVR chips can be programmed in 3 ways:

* ISP (In System Programmer) -- with avrdude program Debian GNU/Linux
 * FT232 based ISP (My toy) http://goofing-with-computer.blogspot.jp/2014/09/ft-232r.html
 * Arduino based ISP (The best known method) https://www.arduino.cc/en/Tutorial/ArduinoISP
  * Program to use to make ISP: https://github.com/rsbohn/arduinoisp
* Serial line connection -- with dfu-programmer program on Debian GNU/Linux
 * Requires bootloader code on chip
* High voltage programming -- Not for me for now http://www.atmel.com/webdoc/stk500/stk500.highVoltageProgramming.html