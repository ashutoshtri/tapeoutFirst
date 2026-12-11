/*
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module palette (
    input  wire [2:0] color_index,
    output reg  [5:0] rrggbb
);

  always @(*) begin
    case (color_index)
      3'd0: rrggbb = 6'b110001;  // red
      3'd1: rrggbb = 6'b111000;  // orange
      3'd2: rrggbb = 6'b111100;  // yellow
      3'd3: rrggbb = 6'b101101;  // green
      3'd4: rrggbb = 6'b001111;  // cyan
      3'd5: rrggbb = 6'b000111;  // blue
      3'd6: rrggbb = 6'b110011;  // purple
      default: rrggbb = 6'b110110;  // pink
    endcase
  end

endmodule
