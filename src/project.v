/*
 * Copyright (c) 2024 Ashutosh
 * SPDX-License-Identifier: Apache-2.0
 *
 * Arc Reactor: a pulsing, bouncing Iron Man style arc reactor flying over
 * a starfield, drawn procedurally on a VGA screen (640x480 @ 60 Hz).
 *
 * ui_in[0]: freeze  - stop the reactor from moving
 * ui_in[1]: rainbow - rainbow rings instead of the classic blue glow
 * ui_in[2]: overload - spin the rings 4x faster
 */

`default_nettype none

module tt_um_ashutosht_ironman (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  localparam RADIUS = 10'd64;
  localparam DISPLAY_WIDTH = 10'd640;
  localparam DISPLAY_HEIGHT = 10'd480;

  // VGA signals
  wire hsync;
  wire vsync;
  reg [1:0] R;
  reg [1:0] G;
  reg [1:0] B;
  wire video_active;
  wire [9:0] pix_x;
  wire [9:0] pix_y;

  wire cfg_freeze   = ui_in[0];
  wire cfg_rainbow  = ui_in[1];
  wire cfg_overload = ui_in[2];

  // TinyVGA PMOD
  assign uo_out  = {hsync, B[0], G[0], R[0], vsync, B[1], G[1], R[1]};

  assign uio_out = 0;
  assign uio_oe  = 0;

  wire _unused_ok = &{ena, ui_in[7:3], uio_in};

  hvsync_generator vga_sync_gen (
      .clk(clk),
      .reset(~rst_n),
      .hsync(hsync),
      .vsync(vsync),
      .display_on(video_active),
      .hpos(pix_x),
      .vpos(pix_y)
  );

  // Reactor centre and motion
  reg [9:0] cx;
  reg [9:0] cy;
  reg dir_x;
  reg dir_y;
  reg [7:0] frame;

  // Distance from the centre (octagonal approximation of a circle)
  wire [9:0] dx = (pix_x >= cx) ? pix_x - cx : cx - pix_x;
  wire [9:0] dy = (pix_y >= cy) ? pix_y - cy : cy - pix_y;
  wire [9:0] dmax = (dx > dy) ? dx : dy;
  wire [9:0] dmin = (dx > dy) ? dy : dx;
  wire [9:0] rdist = dmax + {1'b0, dmin[9:1]};

  wire [7:0] phase = cfg_overload ? {frame[5:0], 2'b00} : frame;
  wire [5:0] ring  = rdist[5:0] - phase[7:2];

  // Rotating "spokes" of the reactor core
  wire spoke = (dx[5:2] == dy[5:2]) || (dx[5:3] == 0) || (dy[5:3] == 0);

  wire [5:0] color;
  palette palette_inst (
      .color_index(rdist[5:3] + phase[6:4]),
      .rrggbb(color)
  );

  // Twinkling starfield: sparse pseudo random pixels
  wire star = (pix_x[2:0] == 3'b101) && (pix_y[2:0] == 3'b011) &&
              ((pix_x[8:3] ^ {pix_y[5:3], pix_y[8:6]}) == {frame[7:6], 4'b1010});

  reg [5:0] rgb;
  always @(*) begin
    rgb = 6'b000000;
    if (rdist < 10'd10) begin
      rgb = 6'b111111;                                   // white hot core
    end else if (rdist < 10'd20) begin
      rgb = phase[3] ? 6'b101111 : 6'b011111;            // pulsing inner glow
    end else if (rdist < 10'd44) begin
      if (spoke && ring[3])
        rgb = cfg_rainbow ? color : 6'b011011;           // spinning spokes
      else
        rgb = 6'b000001;
    end else if (rdist < 10'd56) begin
      rgb = ring[2] ? (cfg_rainbow ? color : 6'b001111) : 6'b000010; // coil ring
    end else if (rdist < RADIUS) begin
      rgb = 6'b101010;                                   // metal casing
    end else if (star) begin
      rgb = 6'b111111;
    end
  end

  always @(posedge clk) begin
    if (~rst_n) begin
      R <= 0;
      G <= 0;
      B <= 0;
    end else begin
      R <= video_active ? rgb[5:4] : 2'b00;
      G <= video_active ? rgb[3:2] : 2'b00;
      B <= video_active ? rgb[1:0] : 2'b00;
    end
  end

  // Move the reactor once per frame
  wire frame_start = (pix_x == 0) && (pix_y == 0);

  always @(posedge clk) begin
    if (~rst_n) begin
      cx    <= 10'd320;
      cy    <= 10'd240;
      dir_x <= 1;
      dir_y <= 0;
      frame <= 0;
    end else if (frame_start) begin
      frame <= frame + 1;
      if (!cfg_freeze) begin
        cx <= dir_x ? cx + 2 : cx - 2;
        cy <= dir_y ? cy + 1 : cy - 1;
        if (dir_x && cx >= DISPLAY_WIDTH - RADIUS - 2) dir_x <= 0;
        if (!dir_x && cx <= RADIUS + 2) dir_x <= 1;
        if (dir_y && cy >= DISPLAY_HEIGHT - RADIUS - 1) dir_y <= 0;
        if (!dir_y && cy <= RADIUS + 1) dir_y <= 1;
      end
    end
  end

endmodule
