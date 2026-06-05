`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/09 16:59:02
// Design Name: 
// Module Name: ghost_sprite
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module ghost_sprite(
    input  logic [3:0] sprite_x,
    input  logic [3:0] sprite_y,
    output logic       is_on
);

    always_comb begin
        // 宽松一点的“圆形幽灵”
        if (
            (sprite_y >= 1  && sprite_y <= 14) &&
            (sprite_x >= 2  && sprite_x <= 13)
        )
            is_on = 1;
        else
            is_on = 0;
    end

endmodule

