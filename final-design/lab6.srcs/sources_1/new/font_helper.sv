`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/20 22:24:22
// Design Name: 
// Module Name: font_helper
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


module font_helper(
    input clk,
    input [9:0] DrawX,
    input [9:0] DrawY,
    input [31:0] score_value,
    output is_text_pixel
    );
// 字体 ROM 接口
    logic [10:0] font_addr;
    logic [7:0]  font_data;
    
    font_rom font_rom_inst (
        .addr(font_addr),
        .data(font_data)
    );

    // 屏幕布局参数
    parameter TEXT_START_X = 16;
    parameter TEXT_START_Y = 16;
    parameter CHAR_WIDTH   = 8;
    parameter CHAR_HEIGHT  = 16;
    
    // 字符串缓冲区： "SCORE: " (7 chars) + "0000" (4 digits) = 11 chars
    logic [6:0] char_code; // ASCII 码
    
    // 计算当前像素属于第几个字符
    logic [3:0] char_index;
    logic [2:0] pixel_x_in_char;
    logic [3:0] pixel_y_in_char;
    
    assign char_index = (DrawX - 16) / 8;
    assign pixel_x_in_char = (DrawX - 16) % 8;
    assign pixel_y_in_char = (DrawY - 16) % 16;

    // 分数拆解 (BCD) - 简单起见，这里假设分数小于 10000
    // 用简单的模运算逻辑计算每一个位的数字
    logic [3:0] digit_1000, digit_100, digit_10, digit_1;
    assign digit_1000 = (score_value / 1000) % 10;
    assign digit_100  = (score_value / 100) % 10;
    assign digit_10   = (score_value / 10) % 10;
    assign digit_1    = score_value % 10;

    always_comb begin
        // 默认不显示
        char_code = 7'h00; 
        
        // 判定显示区域：左上角一行文字
        if (DrawY >= TEXT_START_Y && DrawY < TEXT_START_Y + CHAR_HEIGHT &&
            DrawX >= TEXT_START_X && DrawX < TEXT_START_X + 11 * CHAR_WIDTH) begin
            
            case (char_index)
                0: char_code = 7'h53; // S
                1: char_code = 7'h43; // C
                2: char_code = 7'h4F; // O
                3: char_code = 7'h52; // R
                4: char_code = 7'h45; // E
                5: char_code = 7'h3A; // :
                6: char_code = 7'h20; // (space)
                
                // 数字部分 (ASCII '0' = 0x30)
                7: char_code = 7'h30 + digit_1000;
                8: char_code = 7'h30 + digit_100;
                9: char_code = 7'h30 + digit_10;
                10: char_code = 7'h30 + digit_1;
                default: char_code = 7'h20;
            endcase
        end
    end

    // 查表地址 = ASCII * 16 + Row
    assign font_addr = {char_code, pixel_y_in_char};
    
    // 判断当前像素点是否发光 (字模中该位为1)
    // font_data 的 bit 7 对应最左边像素
    assign is_text_pixel = font_data[7 - pixel_x_in_char];
    
    
endmodule
