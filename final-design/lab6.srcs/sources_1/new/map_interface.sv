`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/19 03:10:34
// Design Name: 
// Module Name: map_interface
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


module map_interface(
    input  logic        clk,             // 必须接 100MHz 系统时钟
    input  logic [9:0]  DrawX,           // VGA 当前扫描 X
    input  logic [9:0]  DrawY,           // VGA 当前扫描 Y
    
    // BRAM 接口 (连接到 Block Design 的 BRAM_PORTB)
    output logic [31:0] bram_addr,       // 读地址
    output logic        bram_clk,        // 输出时钟给 BRAM
    output logic        bram_en,         // 读使能
    output logic [3:0]  bram_we,         // 写使能
    input  logic [31:0] bram_rddata,     // 从 BRAM 读回的数据
    
    // 输出给 Color Mapper
    output logic [1:0]  grid_type        // 0=空, 1=墙, 2=豆子
);
    // 地图参数
    parameter TILE_SIZE = 16;
    parameter MAP_WIDTH = 28;
    // 屏幕居中偏移量
    parameter OFFSET_X  = 96; 
    parameter OFFSET_Y  = 0;

    logic [5:0] grid_x;
    logic [5:0] grid_y;
    logic [31:0] map_index;


    // (DrawX - 96) / 16
    assign grid_x = (DrawX - OFFSET_X) / TILE_SIZE;
    assign grid_y = (DrawY - OFFSET_Y) / TILE_SIZE;
    
    // 计算线性索引 (Index = y * width + x)
    assign map_index = grid_y * MAP_WIDTH + grid_x;
    
    // 设置 BRAM 接口信号
    assign bram_clk  = clk;   
    assign bram_en   = 1'b1;  // 始终开启读权限
    assign bram_we   = 4'b0;  // 显卡只读，绝不写入
    
    // 地址映射
    //assign bram_addr = {21'b0, map_index}; 
    assign bram_addr = {21'b0, map_index} << 2;
    // 5. 解析数据并输出
    // 我们约定：C代码往 BRAM 里存 0=空, 1=墙, 2=豆子
    // 直接把读到的数据的低2位输出即可

    always_comb begin
        if (DrawX >= OFFSET_X && DrawX < (OFFSET_X + MAP_WIDTH * TILE_SIZE) &&
            DrawY >= OFFSET_Y && DrawY < (OFFSET_Y + 31 * TILE_SIZE)) begin
            grid_type = bram_rddata[1:0];
        end else begin
            grid_type = 2'd0; // 地图外默认为空
        end
    end
endmodule
