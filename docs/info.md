<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

An Iron Man style **arc reactor** bounces around a 640x480 VGA screen over a twinkling starfield.
Everything is drawn procedurally (no ROM): each pixel's distance from the reactor centre is computed
with an octagonal approximation (max + min/2), and that distance selects a white-hot core, a pulsing
inner glow, rotating spokes, an animated coil ring and a grey metal casing. A frame counter drives the
animation, and the reactor moves 2 px/frame horizontally and 1 px/frame vertically, bouncing off the edges.

## How to test

Connect a TinyVGA PMOD to the output pins and a VGA monitor, apply a 25.175 MHz clock and reset.

- `ui[0]` freeze: stop the reactor where it is
- `ui[1]` rainbow: rainbow coloured spokes and rings
- `ui[2]` overload: rings spin 4x faster

## External hardware

TinyVGA PMOD
