`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/18 09:26:54
// Design Name: 
// Module Name: pacman_sprite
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


module pacman_sprite(
    input [3:0] sprite_x,
    input [3:0] sprite_y,
    output is_on
    );
    
    logic [15:0] row_bits;

    always_comb begin
        case (sprite_y)
            // 向右张嘴的 Pac-Man 形状 (1=实体, 0=透明)
            4'd0:  row_bits = 16'b0000_0111_1110_0000;
            4'd1:  row_bits = 16'b0001_1111_1111_1000;
            4'd2:  row_bits = 16'b0011_1111_1111_1100;
            4'd3:  row_bits = 16'b0111_1111_1111_1110;
            4'd4:  row_bits = 16'b0111_1111_1111_1111;
            4'd5:  row_bits = 16'b1111_1111_1111_1110;
            4'd6:  row_bits = 16'b1111_1111_1111_0000;
            4'd7:  row_bits = 16'b1111_1111_1100_0000;
            4'd8:  row_bits = 16'b1111_1111_1100_0000;
            4'd9:  row_bits = 16'b1111_1111_1111_0000;
            4'd10: row_bits = 16'b1111_1111_1111_1110;
            4'd11: row_bits = 16'b0111_1111_1111_1111;
            4'd12: row_bits = 16'b0111_1111_1111_1110;
            4'd13: row_bits = 16'b0011_1111_1111_1100;
            4'd14: row_bits = 16'b0001_1111_1111_1000;
            4'd15: row_bits = 16'b0000_0111_1110_0000;
            default: row_bits = 16'h0000;
        endcase
    end

    // 取位操作：X=0对应最高位(左边)
    assign is_on = row_bits[15 - sprite_x];
endmodule
