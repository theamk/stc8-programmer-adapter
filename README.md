# Simple STC8 programmer

## Highlights:

- It's a serial adapter with level shifters
- Toggling DTR powers device off momentarily - that's how you enter STC8 bootloader
  - Unlike simpler designs, we cut high-side rail - so adapter works even if device is self-powered
- Flexible power options
  - Start from either USB power or external power
  - Optionally regulate down to 3.3V

## Assembling:
- Order PCB with assembly service, choose front side to assemble
- Install a 6-pin CP2102 module
  - Search for "CP2102 Type-C MICRO USB To UART TTL Module 6Pin"
    - Important! the board comes in two length: 16x20mm (often blue) and 16x25mm (often purple)
    - V1 of PCB works best with shorter (blue) board
    - Purple board will stick out and will need modified case
- Install 3x LEDs, common 3mm kind
  - LED is through-hole, small (3mm), any color will work
    - My device: TX red, RX yellow, VOUT green
  - Polarity:
     - Short LED pin goes to square hole (-)
     - Long LED pin goes to round hole (+)
- Install 3x 3-pin .100 (2.54mm) headers, put 3x jumpers on them
  - Any .100 headers will work, they often come in long rows (40 pins) that you can break away as needed
  - You also need 3x 2.54mm jumper blocks, they are often found on motherboards
  - Alternatively, a small slide switch (SS12D00) will fit instead
- Install power switch (SS12D10)
  - Any slide switch with 4.7mm inter-pin spacing will work
- Optional: install power input connector
- Install output connectors:
  - 4-pin .100 header for wire connectors
  - 4-pin shrouded connector for programming adapter
- Print the enclosure (see this repo), install with 2x 2x6mm self-tapping screws

Test:
- Plug the device and turn on power, output LED should turn on.
- Open terminal - power LED will blink.
- Send some text - TX led should blink, there should be no response
- Short TX and RX on header, send some text - expect to see echo, both LEDs would blink

## Updating device name
Once device works, you can update device name to make it easier to distinguish from other serial adapters.
While at it, we also set a random serial number, so one device can be distinguished from another.
```
uvx --from git+https://github.com/VCTLabs/cp210x-program cp210x-program.py --set-serial-number=$SRANDOM --set-product-string=stc8-programmer-adapter --write-cp210x
```

Unplug, replug, and verify the new strings with:
```
ls -l /dev/serial/by-id/
```
Example output:
```
total 0
lrwxrwxrwx 1 root root 13 Dec 30 20:37 usb-Silicon_Labs_stc8-programmer-adapter_3078300243-if00-port0 -> ../../ttyUSB0
```


## Target Pinout

Traditional pinout on many breakout boards is `Vcc RX TX GND`
It's pretty dangerous - pogo plug insterted upside down, or clip clipped on wrong board side swaps `VCC` and `GND`, which can damage electronics if the power supply is powerful enough

This programmer uses the following pinout, which is safe even if plugged backwards:
- 1 VCC (red wire)
- 2 RX (white wire)
- 3 GND (black wire)
- 4 TX (yellow wire)

## Suggested accessories:
- Programming pogo board
- Programming clip
