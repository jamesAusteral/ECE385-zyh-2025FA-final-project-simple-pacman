//-------------------------------------------------------------------------
//    Color_Mapper.sv                                                    --
//    Stephen Kempf                                                      --
//    3-1-06                                                             --
//                                                                       --
//    Modified by David Kesler  07-16-2008                               --
//    Translated by Joe Meng    07-07-2013                               --
//    Modified by Zuofu Cheng   08-19-2023                               --
//                                                                       --
//    Fall 2023 Distribution                                             --
//                                                                       --
//    For use with ECE 385 USB + HDMI                                    --
//    University of Illinois ECE Department                              --
//-------------------------------------------------------------------------

module  color_mapper ( 
    input  logic [9:0] PacmanX, PacmanY, // 【改动点】接收 MicroBlaze 的坐标
    input  logic [9:0] GhostAX, GhostAY,
    input  logic [9:0] GhostBX, GhostBY,
    
    input  logic [9:0] DrawX, DrawY,     // VGA 扫描坐标
    input  logic [9:0] Pacman_size,      // 暂时保留接口
    
    input  logic [1:0] grid_type, //从 map_interface 传来的类型
    output logic [3:0] Red, Green, Blue,  // 输出颜色
    
    input logic is_text
);
    
    logic pacman_on;
    logic is_pacman_pixel;
    logic [9:0] dist_x, dist_y;
    logic [3:0] sprite_x, sprite_y;

    // 计算相对坐标
    assign dist_x = DrawX - PacmanX;
    assign dist_y = DrawY - PacmanY;

    // 实例化 Pacman Sprite
    // 只取低4位传给sprite，因为它只有16x16
    assign sprite_x = dist_x[3:0];
    assign sprite_y = dist_y[3:0];

    pacman_sprite pacman_inst (
        .sprite_x(sprite_x),
        .sprite_y(sprite_y),
        .is_on(is_pacman_pixel)
    );



    always_comb begin
        pacman_on = (DrawX >= PacmanX && DrawX < PacmanX+16 &&
                     DrawY >= PacmanY && DrawY < PacmanY+16);
    end

    //-------------------------
    // Ghost A Sprite
    //-------------------------
    logic ghostA_on, is_ghostA_pixel;
    logic [9:0] gA_dx = DrawX - GhostAX;
    logic [9:0] gA_dy = DrawY - GhostAY;

    ghost_sprite ghostA_inst (
        .sprite_x(gA_dx[3:0]),
        .sprite_y(gA_dy[3:0]),
        .is_on(is_ghostA_pixel)
    );

    assign ghostA_on = (DrawX >= GhostAX && DrawX < GhostAX+16 &&
                        DrawY >= GhostAY && DrawY < GhostAY+16);

    //-------------------------
    // Ghost B Sprite
    //-------------------------
    logic ghostB_on, is_ghostB_pixel;
    logic [9:0] gB_dx = DrawX - GhostBX;
    logic [9:0] gB_dy = DrawY - GhostBY;

    ghost_sprite ghostB_inst (
        .sprite_x(gB_dx[3:0]),
        .sprite_y(gB_dy[3:0]),
        .is_on(is_ghostB_pixel)
    );

    assign ghostB_on = (DrawX >= GhostBX && DrawX < GhostBX+16 &&
                        DrawY >= GhostBY && DrawY < GhostBY+16);



    // 豆子渲染辅助逻辑
    // 判断当前像素是否在格子的中心区域 (4x4 大小)
    // 格子是 16x16 (0-15)。中心区域选在 [6,9] 区间
    logic is_bean_pixel;
    assign is_bean_pixel = (DrawX[3:0] >= 6 && DrawX[3:0] <= 9) && 
                           (DrawY[3:0] >= 6 && DrawY[3:0] <= 9);

    // 颜色输出逻辑
    always_comb begin
        // A. 首先计算 pacman_on (判定边界)
        if ( DrawX >= PacmanX && DrawX < PacmanX + 16 &&
             DrawY >= PacmanY && DrawY < PacmanY + 16 ) begin
            pacman_on = 1'b1;
        end else begin
            pacman_on = 1'b0;
        end

        // B. 默认背景色 (黑色) - 最底层
        Red = 4'h0; Green = 4'h0; Blue = 4'h0; 
        
        if (is_text) begin
            Red = 4'hF; Green = 4'hF; Blue = 4'hF;
        end
        
        // 层级 1: Pac-Man (最顶层，遮挡一切)
        else if (pacman_on == 1'b1 && is_pacman_pixel == 1'b1) begin
            Red = 4'hF; Green = 4'hF; Blue = 4'h0; // 黄色
        end
        
       // Ghost A
        else if (ghostA_on && is_ghostA_pixel) begin
            Red = 4'hF; Green = 0; Blue = 0; // 红色
        end

        // Ghost B
        else if (ghostB_on && is_ghostB_pixel) begin
            Red = 0; Green = 0; Blue = 4'hF; // 蓝色
        end
        
        // 层级 2: 地图元素 (墙或豆子)
        else begin
            case (grid_type)
                2'd1: begin // 墙壁
                    // 蓝墙
                    Red = 4'h0; Green = 4'h0; Blue = 4'hF; 

                end
                2'd2: begin // 豆子
                    if (is_bean_pixel) begin
                        // 豆子颜色 (浅粉/白)
                        Red = 4'hF; Green = 4'hB; Blue = 4'hB; 
                    end
                end
                default: ; // 空地 (保持默认黑色)
            endcase
        end      
    end 
    
endmodule
