<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

The **Avengers logo** (a 64x64 1-bit bitmap stored in a ROM, drawn at 2x scale so it shows as 128x128) bounces around a 640x480 VGA screen,
like an old DVD screensaver. Every time it hits an edge it changes direction and moves to the next
colour in an 8-colour palette.

## How to test

Connect a TinyVGA PMOD and a VGA monitor, apply a 25.175 MHz clock and reset.

- `ui[0]` tile: repeat the logo across the whole screen
- `ui[1]` color: colour the logo from the palette (changes on every bounce) instead of white

## External hardware

TinyVGA PMOD
