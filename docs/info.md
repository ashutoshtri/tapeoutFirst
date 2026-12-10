<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This project displays an Iron Man logo that bounces around a 640×480 VGA display. The design consists of:

- **Bitmap ROM**: Stores a 128×128 pixel Iron Man image in black and white
- **HVSync Generator**: Generates standard VGA timing signals (horizontal and vertical sync) at 25 MHz
- **Palette**: Maps color indices to 2-bit RGB values for different color effects
- **Motion Controller**: Updates the logo position each frame, bouncing off screen edges with direction reversal
- **Color Cycling**: Changes the logo color each time it bounces (cycling through 8 colors)

The logo bounces smoothly across the display with configurable behavior via input pins. The design outputs VGA signals through a TinyVGA PMOD connector with 2-bit RGB color output plus sync signals.

## How to test

1. **Hardware Setup**:
   - Connect a VGA monitor or display to the TinyVGA PMOD connector
   - Provide a 25 MHz clock to the design
   - Ensure proper power supply connection

2. **Configuration**:
   - **Input Pin 0 (ui_in[0])**: Tile mode - enables tiling of the Iron Man logo across the display
   - **Input Pin 1 (ui_in[1])**: Color mode - enables color palette cycling through 8 different colors

3. **Expected Behavior**:
   - On reset, the Iron Man logo appears at position (200, 200) on the display
   - The logo bounces smoothly toward the right and down
   - When hitting any screen edge, the direction reverses and the color changes
   - In tile mode, the logo repeats across the entire display
   - In color mode, the logo changes color with each bounce

4. **Simulation**:
   - Run the testbench using `make -B` in the test directory
   - Verify VGA timing signals (hsync, vsync) match standard VGA specifications
   - Check pixel output colors match the palette during active display periods

## External hardware

List external hardware used in your project (e.g. PMOD, LED display, etc), if any
