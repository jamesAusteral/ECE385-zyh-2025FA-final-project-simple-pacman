//-------------------------------------------------------------------------
//    mb_usb_hdmi_top.sv                                                 --
//    Zuofu Cheng                                                        --
//    2-29-24                                                            --
//    10-14-25                                                           --
//                                                                       --
//    Fall 2025 Distribution                                           --
//                                                                       --
//    For use with ECE 385 USB + HDMI                                    --
//    University of Illinois ECE Department                              --
//-------------------------------------------------------------------------


module mb_usb_hdmi_top(
    input logic Clk,
    input logic reset_rtl_0,
    
    //USB signals
    input logic [0:0] gpio_usb_int_tri_i,
    output logic gpio_usb_rst_tri_o,
    input logic usb_spi_miso,
    output logic usb_spi_mosi,
    output logic usb_spi_sclk,
    output logic usb_spi_ss,
    
    //UART
    input logic uart_rtl_0_rxd,
    output logic uart_rtl_0_txd,
    
    //HDMI
    output logic hdmi_tmds_clk_n,
    output logic hdmi_tmds_clk_p,
    output logic [2:0]hdmi_tmds_data_n,
    output logic [2:0]hdmi_tmds_data_p,
        
    //HEX displays
    output logic [7:0] hex_segA,
    output logic [3:0] hex_gridA,
    output logic [7:0] hex_segB,
    output logic [3:0] hex_gridB
    
);
    
    logic [31:0] keycode0_gpio, keycode1_gpio;
    logic clk_25MHz, clk_125MHz, clk, clk_100MHz;
    logic locked;
    logic [9:0] drawX, drawY, ballxsig, ballysig, ballsizesig;

    logic hsync, vsync, vde;
    logic [3:0] red, green, blue;
    logic reset_ah;
    
    assign reset_ah = reset_rtl_0;
    
    assign clk_100MHz = Clk;
    
    //接收 MicroBlaze 发来的 Pacman 坐标数据
    logic [31:0] pacman_regs;
    logic [9:0]  pacman_x, pacman_y;
    
    //假设 C 代码写入低16位是X，高16位是Y
    assign pacman_x = pacman_regs[9:0];
    assign pacman_y = pacman_regs[25:16];
    
    
    // BRAM 接口信号
    logic [31:0] bram_addr;
    logic [31:0] bram_rddata;
    logic [3:0]  bram_we;
    logic        bram_en;
    logic        bram_clk;
    
    // 地图格子类型
    logic [1:0]  grid_type;
    
    //积分器
    logic [31:0] score_regs;
    
    
    //幽灵
    logic [31:0] ghostA_regs, ghostB_regs;

    logic [9:0] ghostA_x = ghostA_regs[9:0];
    logic [9:0] ghostA_y = ghostA_regs[25:16];
    
    logic [9:0] ghostB_x = ghostB_regs[9:0];
    logic [9:0] ghostB_y = ghostB_regs[25:16];

    
    
    //Keycode HEX drivers
    hex_driver HexA (
        .clk(Clk),
        .reset(reset_ah),
        .in({keycode0_gpio[31:28], keycode0_gpio[27:24], keycode0_gpio[23:20], keycode0_gpio[19:16]}),
        .hex_seg(hex_segA),
        .hex_grid(hex_gridA)
    );
    
    hex_driver HexB (
        .clk(Clk),
        .reset(reset_ah),
        .in({keycode0_gpio[15:12], keycode0_gpio[11:8], keycode0_gpio[7:4], keycode0_gpio[3:0]}),
        .hex_seg(hex_segB),
        .hex_grid(hex_gridB)
    );
    
    mb_block mb_block_i (
        .clk_100MHz(Clk),
        .gpio_usb_int_tri_i(gpio_usb_int_tri_i),
        .gpio_usb_keycode_0_tri_o(keycode0_gpio),
        .gpio_usb_keycode_1_tri_o(keycode1_gpio),
        .gpio_usb_rst_tri_o(gpio_usb_rst_tri_o),
        .reset_rtl_0(~reset_ah), //Block designs expect active low reset, all other modules are active high
        .uart_rtl_0_rxd(uart_rtl_0_rxd),
        .uart_rtl_0_txd(uart_rtl_0_txd),
        .usb_spi_miso(usb_spi_miso),
        .usb_spi_mosi(usb_spi_mosi),
        .usb_spi_sclk(usb_spi_sclk),
        .usb_spi_ss(usb_spi_ss),
        
        .gpio_pacman_regs_tri_o(pacman_regs),
        .gpio_ghostA_regs_tri_o(ghostA_regs),//ai control
        .gpio_ghostB_regs_tri_o(ghostB_regs),//Manual control
        
        .map_bram_addr(bram_addr[12:0]),      // 来自 map_interface
        .map_bram_clk(bram_clk),        // 来自 map_interface
        .map_bram_din(32'b0),           
        .map_bram_dout(bram_rddata),    // 读出的数据 -> 发给 map_interface

        .map_bram_we(bram_we[0]),           // 来自 map_interface 只要第0位？
        
        .gpio_score_tri_o(score_regs) //积分器
    );
        
    //clock wizard configured with a 1x and 5x clock for HDMI
    clk_wiz_0 clk_wiz (
        .clk_out1(clk_25MHz),
        .clk_out2(clk_125MHz),
        .reset(reset_ah),
        .locked(locked),
        .clk_in1(Clk)
    );
    
    //VGA Sync signal generator
    vga_controller vga (
        .pixel_clk(clk_25MHz),
        .reset(reset_ah),
        .hs(hsync),
        .vs(vsync),
        .active_nblank(vde),
        .drawX(drawX),
        .drawY(drawY)
    );    

    //Real Digital VGA to HDMI converter
    hdmi_tx_0 vga_to_hdmi (
        //Clocking and Reset
        .pix_clk(clk_25MHz),
        .pix_clkx5(clk_125MHz),
        .pix_clk_locked(locked),
        .rst(reset_ah),
        //Color and Sync Signals
        .red(red),
        .green(green),
        .blue(blue),
        .hsync(hsync),
        .vsync(vsync),
        .vde(vde),
        
        //aux Data (unused)
        .aux0_din(4'b0),
        .aux1_din(4'b0),
        .aux2_din(4'b0),
        .ade(1'b0),
        
        //Differential outputs
        .TMDS_CLK_P(hdmi_tmds_clk_p),          
        .TMDS_CLK_N(hdmi_tmds_clk_n),          
        .TMDS_DATA_P(hdmi_tmds_data_p),         
        .TMDS_DATA_N(hdmi_tmds_data_n)          
    );

    
    //Ball Module
//    ball ball_instance(
//        .Reset(reset_ah),
//        .frame_clk(vsync),                    //Figure out what this should be so that the ball will move
//        .keycode(keycode0_gpio[7:0]),    //Notice: only one keycode connected to ball by default
//        .BallX(ballxsig),
//        .BallY(ballysig),
//        .BallS(ballsizesig)
//    );
    
    //Color Mapper Module   
    color_mapper color_instance(
//        .BallX(ballxsig),
//        .BallY(ballysig),
        .PacmanX(pacman_x),    // 连到 MicroBlaze 的数据
        .PacmanY(pacman_y),
        .DrawX(drawX),
        .DrawY(drawY),
        .grid_type(grid_type),
//        .Ball_size(ballsizesig),
        .Red(red),
        .Green(green),
        .Blue(blue),
        .is_text(is_text),
        
        .GhostAX(ghostA_x),
        .GhostAY(ghostA_y),
        .GhostBX(ghostB_x),
        .GhostBY(ghostB_y)
    );
    
    map_interface map_record(
        .clk(clk_100MHz),       // 使用系统时钟
        .DrawX(drawX),          // VGA 当前扫描 X
        .DrawY(drawY),          // VGA 当前扫描 Y
        // BRAM 接口
        .bram_addr(bram_addr),
        .bram_clk(bram_clk),
        .bram_en(bram_en),
        .bram_we(bram_we),
        .bram_rddata(bram_rddata),
        // 输出结果 (连到 Color Mapper)
        .grid_type(grid_type)
    );
    
    logic is_text;
    font_helper text_gen (
        .clk(Clk),
        .DrawX(drawX), .DrawY(drawY),
        .score_value(score_regs),
        .is_text_pixel(is_text)
    );
    
endmodule
