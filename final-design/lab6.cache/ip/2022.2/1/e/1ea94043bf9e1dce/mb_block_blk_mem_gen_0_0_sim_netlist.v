// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Nov 19 03:06:52 2025
// Host        : James-Auster running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ mb_block_blk_mem_gen_0_0_sim_netlist.v
// Design      : mb_block_blk_mem_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "mb_block_blk_mem_gen_0_0,blk_mem_gen_v8_4_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clka,
    rsta,
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    rstb,
    enb,
    web,
    addrb,
    dinb,
    doutb,
    rsta_busy,
    rstb_busy);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) input rsta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [31:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB RST" *) input rstb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [3:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [31:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;
  output rsta_busy;
  output rstb_busy;

  wire [31:0]addra;
  wire [31:0]addrb;
  wire clka;
  wire clkb;
  wire [31:0]dina;
  wire [31:0]dinb;
  wire [31:0]douta;
  wire [31:0]doutb;
  wire ena;
  wire enb;
  wire rsta;
  wire rsta_busy;
  wire rstb;
  wire rstb_busy;
  wire [3:0]wea;
  wire [3:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "32" *) 
  (* C_ADDRB_WIDTH = "32" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "2" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "1" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     10.7492 mW" *) 
  (* C_FAMILY = "spartan7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "1" *) 
  (* C_HAS_RSTB = "1" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "mb_block_blk_mem_gen_0_0.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "2" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "2048" *) 
  (* C_READ_DEPTH_B = "2048" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "1" *) 
  (* C_USE_BYTE_WEA = "1" *) 
  (* C_USE_BYTE_WEB = "1" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "4" *) 
  (* C_WEB_WIDTH = "4" *) 
  (* C_WRITE_DEPTH_A = "2048" *) 
  (* C_WRITE_DEPTH_B = "2048" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "spartan7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_5 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[12:2],1'b0,1'b0}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addrb[12:2],1'b0,1'b0}),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb(dinb),
        .douta(douta),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[31:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(rsta),
        .rsta_busy(rsta_busy),
        .rstb(rstb),
        .rstb_busy(rstb_busy),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[31:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(web));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VHPlDkoDlWlBfBMvPBmGYmaek3s9hXXhjF28kllYPnaNm3TSnzzpXHWHc8Ye9/2L2yiQfJ1hTWou
Ia/zeQ8h9/dtr6QB5YkyW4wlb/LbMgXb+DGIXPSllNl0IMsRQIcQDbcQm1bO/nlhb+2pjxiuaQrl
DbvxoDwPs7z3LunRxsg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lmIhoX8hXuc7tNV1sXY1K2/gXL7Y7Hq73qQF7+x03UWWTRd3uhGmVQtOMVbhIW+66UkWUHiD26zL
fzqGor8bgSNGpSFyS11k4TwLQT4OfAMGO8C9Qmmh4+VENBnpS9TW+wHzCv8oUwht7xYtYRZvOvYK
F3fMppz2sBkUd1lciw98ZE/UmNkhqBuMfIYF43j45DEJ55PBhOZNg91Ls4v3qBHyBAaYPFFoMry3
d5Fw1PZyFQSEOSSpwgyds2aN0g6oIwl7zm0LJrM9VDAOxBUE50hk+oHr4jj8J8UhHQJnlEHm1Idm
rvxKygNKRvfSpa90NYxZJFYgqnrMYg+19+9aZA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VkyCjO2onoeZWEoYQ/4ue7X5mkHyTYVW9xjdoTsGS4GdP/Q64VaCZL/jr6R8DVDXPMnH7tRMrDpo
jpYBnyzSgOkfgqM+96ioC2fDyAaG4gYgGLmrBR6qK3/mxXwAZZX+GJ9R/eWXkc9h8xN+gsSSX6/M
jIQCgeT6q7PB4dWT6KY=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Iub91V+TnhVlZCSLu6iKmFjix71y6/l83OPTs8uewWvkE7WcqYxEKi9fonXEkzAtWzuKwEUqnOlN
VBsNJqPUdKcd22q523mrdt89mpdosWD+hvZdO7ELhJniY5u9h49FFkubpN2JiUTcIcKEYxVNlds4
wyvaYUqbPVH5v2ooJwDdimS4GVn9HerCOgPwfshvQDNlMTxLcYju4v8BHMc5Rub9Q/ihvpQU74v2
ouZ9XIwA+C6pBLwvaqS8jE7HXOokgqJilaX/W/t+KEgiFry/txRTMU9WMD7tCN7lcfjCydmS3Lq+
3u6Hsr0S8BwNjcaDpZDnBTygUJd4JSqREnk33w==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
U46EWFmKmpZGaWfyL+dokyQtJtaOYsa7HCW/+fdtw9/yHKTWFpmqKBZngBj5rPkNhtTDDCJkqsYj
tUXg1j4tgIBaCQn9B0q/aG+B3gPLrudp9hLL25mVbsfiTzdekiV2hJMmhuMoavKKPJHC6zyW7kZi
80er82OQy8h+Df/fe6TRjH9xEt3/b80tRKUMbxkLfnnkAyyf1KfOhB6/uyI4mwXuQR+DsAbzybKR
YtXpOiW72tGrXTFlzcwbHamWZefqsilVpBw6V5dh33vYKGx50xwWpj76maAkpQrOpB7zufeldJe4
W1UOEN84AZdRTLkVSxamWo/wp8nP9fiGS/ItRw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qczgIJYpE/SzErzK7eWJBGcDFEzDLm8cKbwJbPXuM6YnJxx44W+E60R3war7K2QGFAkOoCDUtDC7
SghJGF32btaDLzeKm0tQ669sBtQmMIaBrlt7I9QBkNM8zN9GL92qxNC9o3UVWMOYy5BmH8nUPgcE
O6lRubeltlrTuDe7UJQ2nEPHcXjpUJJ8dxktyW+LovBy1OxW8g4GRAsmEJsoOEg0HuDdWcc4IshJ
PvwPJ7LblELAKsdkSt65y9VaklaEm7MlH4ImlgIa74TgRmutLUbWxM1QYhGE5rAzFhGU5i3RJOdx
L3N7GGGvLMW2z9NSHbIFX+/eNII9fNJ9nZbgLA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ti1NUgDv8YPk90APMwfu/mRr38QYwAxZfv0T6zQ89YS55t2EquEGVqrEafYX6rTydLOw8le1Oucv
f2oERpSSSTih/ScZneSZmuPE/Zh2BU1Ajv0j+/+0uEWXU+5lLPbDJjnapTmJXih1MYPf0SHpZZmE
BKj2IEBI9MPZlh6bxpa5BWJnyPdAvHf+UNaMXU9+pmbtrzUVebql4mFJu45Z3+ehmFY4FBW3zXMF
44C4TlHACLwL3vHVMCVfeKhgdVDbpE+/IFhTStz7mZ9h9RKGanQcs6YDVM1R+2RKA1QT1fX4FiQc
1V+FGmrm1ujxmFGXwpfNKByVlfCY0oWhRJCYYQ==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
HuEXFK0NXt09xU2yxxjng1OLsT+ZEM4EhqBgpr9D2ljw2vDaMBrqEsRQTc2B9soDq3ewDduHJXBd
OGYxkPnoN6LhjULtB2nTgjcH6NxA4puZ1ZNcndDndVBo8rTW5W1OqHq6InAG0CqPpTIkuqz3ECPl
EysI++MCDfH6tIzlekxJFIJ1McJsTq5rFuLzMMcrmkBxgcayDpOcCFuzZzCczxmt/cCCIKmDybwT
OQXmOcLJoYLP4sFu6R9c6xO8i6p++crv2N3eIxZHKbek9xBBZqQM9EYuEtsbkqAs9XZpa16i5njR
BDFxTKcP6r7JgFALJE89AZhBbate5JXWp0v4ECZD18aEL17CipwcWPutNMdG1apzSPP5y59n7rMG
yxBPz1gKHc3Emkl4WcO0hjICxqmO6dMXoY8JvBSf6ry2l0sH9Ihr3Bq5WWmlhPHnoaNr5jl//vNe
KfToWtn97eoVSt1LnmXXnSpdigbHr0UIg8AdkpdkuNRaWdVicDdgSo49

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mokwst2bn6UxD6V9UdIgCIG1QQ/d0FiJqYGOTI2eHPV6YElaLjnJ8DnQmZnGS95o3x93FDOoa58C
RwYsX1fVoVtXkj1LuZq0k7q9vEe4T8xMjpkeYtIHY9k0Xhy1Lq/xRlfzGAf9fvf9e+f4r7aR/Sb/
uCZxxugG5niTwLENY1n3NthYL0jvo8Fmdw4Qg0nTCGWlVCws+09K0g9/lx6I9EcuHHemcHO3fOZG
lMc4NaPNozKwnyDMoWUkwiVxyFEPFaQLNYqzjvR+CqrWfhFLo96JWhL+eaDoNuZoBVYQtNH5ZwBL
BoO27Pw10lgcReGlZBz3BLO7T4ddynCx0+eSnw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PiP7AjOQqqouyQMoBQqgWIDhUSViq94rIvGiIJ/UKMDspM/yXw1caE8AhWHTjYckC4yLpPAz5P6s
1Z6flzDPrzVwg4e59X2cc4IMCHhedna0rDO804njcc6amRDTeLsMLTkWfvomB4xwszm2AgT+PRnB
WHd09ZUDVFjiBXT+Oa9AicgGJHrX3w823yBPuAa704kje/SzgtiDpcTU1eLmLhLW7LpEd9KIHd9s
ER7Uk9Orws0Kq9PMTqMX4hMn5K5mFakOeOURiEbUjdv5RiIJ2g/PlQXSItM8fHsBTQa6fOaJwQTI
vHwK3a8ZBHpfT1YH+n7wNiNUZwD4SFXm1QVx4g==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ul5ZfTHJwMctaNhYRortUZizYMPYRef7uYqPSuMkxsArnxI/cjGh+KRMwzV86hyp/6TXSJIjm5ec
2wX2UONdPN+DOJ84jYC4JbgJQrPnTj7ioD8uLX/WlyPcQzyF5keqFgj5eR5s13FskVWCuAWf5m9w
mhFEKFjVXDAr7gVgAJh/hL8P6Psrnf+LGfiM8JhnDepsHEYykGlpD3fzru2BGgqHWqPqFMcnyVGl
vysaIXiJz/eYKvO8RGcgd3DJAM/wPm9A0m/DWcmSnczOgTjoqkHcBg2H5uJMLvufzmjImi6LYEqq
v04ESDEN31cSUzqUYcayvMFOnI/WNsWbFIa5+Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 59888)
`pragma protect data_block
RBXWjUD9Y5pK5zTLKQbAIJ1nPyax6BgxIs7yBgElE7H3hRhDEO88Jmg4D1svhrbyL2HWfgEQGQ1E
1ssKw5ioalXtBsTJ1rjeEV3KO6bMW+BvE6ML7kEK3ueLzfgS7dCWWXoMqDrZvnKHeWQbmXxGC3c7
IrxHnZi1AeFpgFmBg+g3Qrq5kVQJGq4FJsSxMrRCJyEVkHUaJ4/3v1zjU43bWiuoO1h9ybVPcW+7
ByKqfnukS1BXBaJA8IMH/5G/lIuS64NfPdXVWxtdB14bYcYKonO17CbXUMs6mE4SHHjOAcekUir8
G5iofjz/kaJTRaw7A6iJ52s6i878P/ATuxqcYTmcubk/Vu8/lxNC22hH9ehhjEOFMVeYVkl4Uxnj
J+gSmah5e0IiVQvbGQMxg6+KGiburRvByfwF0X6NKklaBS7tO7nqaN8A3ZMMKdUE9WOS/oDnSL8s
ZcHQFlsdlzqLCwZFY07MnL1IMhn3B/kHr6gRD0HogLFkj9vbBFF95zxL7O/lym5AS3AwAHY/9EuK
gkebPx8FgKi274JLsSLi9JPpyg00ohJ/XR7B52GeSqVp5BQE+vl4KSVnX7axbqSwUfKUNRCRy30B
pOXg5uU7ORN6IAP2WdNsdsJezUNMtG4qylMHdhY3VJfJi0t+rbFowVWa88VXnsJTPkUyGIFoTid+
/zqeVlvIS9McF5uHin0XIYOIdOaXD6ZPtDLYqipFeekuxONXj5ArTUwiWDE3I9Pu9GTew3LZgmoW
+lF7LOK1N2pA2u8JUxwLTh+NRweObOOfMNzfSEGli/YdjeH8FlWDHB3qKAT2JtKHRp4nZGWjpz0K
UUGp0WcmLPg+5KQM6/Y5ktc72I2odrWHQXOpz0jBnOkFdfknOH+v0+w6qjoK8LCH9DqC0nEGHImI
tL66Xbkl6zU540Bz8RIxnrOJG3sJ69aH4Arp2Eps/KQYC5gdpQoM3Fuzv4bQEc6UPEoPbztZyNa6
M6eS744S27Fx9dep31I8tjuiDsOLtrd29NyszxASr6kJBu8zoXSSpMqfqWU/Hm9FIrf1PpA2kJZW
LXrrS/trWll12bGOT/2V910klZfa2XPrLKuhlK4tA3xZP13xAYHqwXUlNf8yVVtNKUN3hO7z6CXn
ewQAyYjfB/DcM0znUDKSahGTP7lrkQemYPVnCog1wC6bfBdgmTcWbaKjVBePUI1IbbapcaNiazlD
8wZwPkAzjCz4m5qru4QnmXT/JIOuGQ1gRrV/smdVQcShdVv/N3OyqxRWBT/DjjoMhzXVEtH3/qYo
Px343Imw0C/7FAN4/C6eXWBbLoksyDz7+NsV1u8SlKOCnxzhHVVj89IPXm9hpiRYzcU9ik8tXz3B
zKv2coTVqRvnGhJkWMpEOnnrMk6RrbYF4mu9ZTYsw8uS4kKAKXNruveToCfipRUDbDXgG0X/zuir
ICf3ixErsFKqSuZbLK4m3APcCY9grKjCemuGca2waI6JzPpHqDXSj9NwO2xKvKtkBNbiYEySBkN3
l5SDXgM5d/WBSTsfCdbd2XkMvinxc7CQ0nopzCKEmdZL0YiFUtIV6NxwvUJf609tb0ROKbYDyO7Z
YN0DY75ianMIRtF4gjwqS42ODrOxr7TrqagU5sofGQGhjrHZQdmq4IKVekqfMS+Pi9JfhCoO1ScN
ASciFSz9ecQ6Opivrz8KATOEe5SpaHHIhRI+B1sB3FrrVAXEi74yiL46WvlLfBd9aBaSuqhlKEQN
RZyuXB5kfrxnXWDtF7PQ74rEra3bp4CxmwieuFXGnSUwulyCDkC9rLffuJOrGWMsdr1XTDTexiIw
eARzzJjaFHUOp4w2FDkF3ilnMoUPDJtfH4tb/pYIx2KTDH9Y14rzWTo06ZuClLXNmSNd9w0OUih3
l0Sae2Hvc7ebiMz04/mXiHynI/3SBfieS/kPcX4yx8qI3wci6+TqOBPrAuGBr9B50J1X57fuUEBI
c2IEQYm8riuOzw6AiibP9ekVeNEzNuhgO39xUvCkD2uhpbAhyY9nEvFd2NceWCOUvep3ZCEeb58Z
gq+9k47DB5Gf+jm9N1dE5KV6hi8DcfwNEG8MGw3aLcMC4PwUEz1+UfDv/ZCIZsK546R0ctlCuJBQ
LMbEdfRdn/kt6EMoDhFTGj02QLxsDe1GET9ANROV+guum+nig6liIghyMkGsFdo47ySu4dcGSivj
cbzbHK1RnVbM7mTloebz0cvy+rZs+tyZZpAStZttRZgg5OVD0y0fI9FIoEQDpF1wehScSmdYfCBZ
7w9FAQbO30qMCbjqfLq3vCWHLrh+iY5cnCryTVUb5R/nky37QzYX0SIpJVrcgEuA1DsuKPjo9rFq
C56uQYRqn3YgLMdr15tCdn7/y9T8o5ltIIdraglZb8CTKYS/WbhhaPBvGvQJkfZhE7ihHB2jy7BH
d3zS1B0JSbxv1uecX21KnK6RipWh2F8BIYN5yWn9mrFiuIL/Hnr48LovvizgkaQjDIwNPGxm/35r
75n6Qu1++s+HeBsuTd6y96bdT8G3F5zFi6+5hjSOMf+PJSdOf7TGe0kChQZAFUuIzqEwP8pzTQgp
baDLJVbZivrhGaAOZhItLHOakol9qB6I0PI1EfGbayczKWw1wecAuOwg2FukL1u3ko4YnzlR9bXf
2IAZoGu7zs3e1M1i0YLAQQSBqFpQ/uj+H8xsrgSN2qin9U+QBMcxHXKGfovlPAwRNQkvcIXPh9lg
bIHR4vk/iVKshH/rwD8AbLNHa/awFwTfKj1YpnPxygsQWm/SEa2SuRl1DTeE/CErK3x2bCs+ubZC
GW5SORyifjz81bXYcKgstuMNf7bud1FBB2y/qYIdelYQU2jHgNv5jB4wf8a8ZGYqBVo+C9nJOBGr
M2W11Iw/V7xzdWi322WXhpnIrTKoKyklJx1a0inQwqnpxcYcHrAycMJXBxdNX+I/Q5t4VVGcQg4u
rnSdmgc3I2Yuy4SH771begrGIsDnYm2Ktuh+YTwa7G7Id9VH4EY7kXlk0Ltry3I118fx2+KskckX
CGHQC5LCcXnq/GOiI9g4cxX3ouZDA3tVvfvXzm+EvDtL3bOIITd1M4JkZ0QEGP5Myz1Q6YJS6NkW
1oSsfdkbFVbnk1LU5QNMW6Q1qgta+wtXUPssfk0O54S/2hRRD+14E+GSdfe0GNW48LaAEMOGvk82
o78vVqqB5F1HtRfPERYWXLjvbZBhgIxg/f4L8rgoAiWYjNp9pcuqGAUbh0A8muYq/fpKrlTo7ieR
02JcZRVgAvYKNTaTQtJUzHdrrSjUh+wx5zWwl3uwoIJIOojKh7V5Z1xHy7pdANvF9LDJ8bnvztLs
AfF2BegQCgupUQgjvEsyHVkOP4DkG6OW1aqtQt1veKDl2E9/yNkjxf1waKfnQnYv+MDhrjUDXleb
q5H89w7N7qIMI+tKPFYnPh+jlObAumepMLUCn4TI97q1J0FHMIBh5LEUT1G615+jBV5877aBhoHN
onr57a54N/ScTUlZDaQfMJJPFO57cUbE37kB+dQadJcUP12O/MMB1wrmN1wo/rN4/1T5oNseTydu
6nPszUfhEFejzt7sy7eLtr/cPO28/f2igjPxHdM4ykFo3kYC+DcnJ/05nWFMxzsaYeLTmzc8zGye
0KsYoR9tHY7CkiKZpddiqAoliiohprwlhPA2vGfAX/t7CcHCRs3N0NGG5G/KdetbKBbcKfUNrGaY
UTztpX+7XPtV5GwWdluNQ80pLW92C8CSey1ROAQn5f5v5OoM75HGcK9c/apo24x9cS6YMm5iF22T
VxSTp5WEyZQ1XO5426LYy5QIzcQRqP84hLEI7FtaLGHCkWyMAkKcNu7KxUiiAPc0rKueydwSJdoX
oks/+F1ivs7xK5qdOE0BCWeEDhSJg3CRBVLLHbaBHq+cqCgePnCNgVCJigp1n+9uP4ASnO8CxGtk
+pjLqtEHluNm0PtVsjV6p8j9blF34qnXw9Cbg9aqC1QnlWVO+ZgNQGuHEuDjZqKPOv6MVT8vBlsS
Pmj6dPaYneoah50e3xLetmOD6GdH6dYKMQTb6+AnWqwdvG8wZgGl7tkaZRLi2qNolbgR5x8iwQER
lDFZq6BAlkJdy+95JyOK1PAryegd+T2ZCnFTj4vzSVpaMqmT9kipGqBkKmVrbicZxM0Hy7MsHw8p
ZGIroFstkmu6P+I1nIgrK6W5YvOESOgWxwvudgUjNDMAtDTrxIOhYjeZmAaKKLkvVfyk94ZwyQw2
AkrwNNDrhwxXAPi2/vAfNV5FAkmgWJ5yE/09GS4kBdQ4VTrSW4N0DGTllV4AIRAeCIdadtoBVzHW
/QR49GwtsuVyL8BMFZ9gJdSEvAdDPDaxKbcSEkvgr/BkpHoOyFraBjXUCYxoL9ALyv46jLnPIg+a
Uds51S6KSy37rsPGx5Qh+sQ4ZZyEwHmAQcqfbn4XBces9PQ6mZjtrK2xuqRWPkPuFOCq4yEAb83Y
eI9WN4/Nhj4+bhjOQ0Gfb4cgFi5Y6x7MnG4PcYEIAhKyhbIr4H07zS1nZA/is43bSXQjXEEU8yO3
UvtDoQOOBkOS0pn8XoRDamPsrgbYZ4Huyyn6SXSTCiGbfhClBYjUWdhV5qBCIXCzYMloNrQ0HDxC
rTGtV4zI7eBb/UMaAbXNvZA7Awb3VVgsLIGzAYJ/GwEaXCLlZZd1RAbsKamL2h+3q/4IPs9epkXN
Hq21O5xa1BErjittzXWW4RMgFpxH8xeU1vyH7b6A/4AmrDAc/KAZ7itxprwWGfBF/5f93ddQn3gM
12dRecCmDbR4p0OCG4957VXBuYDQYvD7cVNujcp+fir7R7mlgcVH633E7uUmRY/bo2eq8TrKucoO
Xey5x2uwP1qF81edjaE+ADwRwv8jk5gUQitT0alD28RfrWc53WMHi6E3JLblcurFhgekrQMbW12t
hERG7ur4nFeEn53zrUDqjirJDBEIsWjQne8xLa70BktzoYP/SpmTOjvCi2YJB5NJXdnoxM2Y1Wl5
KnfIEaJpPB3+BcjLLDs58VvdQVHV+bSwQ5277m9h3Qir4iHBi6EpomUdL1P8pvW1gD/Pu+Va8rSn
PdkNErsR9i5FbwakgCyqmF5QDJI63TBRG6YDLbya04r4qjZLIYu68iZeFmebmwgbdjriYyiXRNGE
WGxpT9y5caZVYTZkVTcjAgQ4pyMUhgPVQJz1M1mbviKBuA+eDF5glCnqlOtoTNOmktlPX5ioHJkD
pOIUs9m56MWgkX6IhwjbgAVY2UtDZk7fQYKVESF57KrgQHrlqX6/koqLXThJaoS1k/rRr/BSVguk
sYBdziJrF+xBQJAVnYm2NqrqEZWPNMO+QAoCEV1PzfLgBnGlgS4MVWoDffhu6c+Uyyd1nlECabJm
CnaHvxksIGT+msfMYxoAZJBKMgPljCcGsl9yWsXPgS6IZSZvhmqBqnNDuwregvBdgNRX8ixf4M5S
QxpkdIv5CJgp9bAdkMJsxoXDC1ARX3b/KiKcZ82vZIg2vidMN25TKolWLj1zc3noGT+4SILir5sC
NypampcYkO1JH3TKRCXzUy+gKjkJQ6WiLFGk466ZzQU100SbKnBYHe/ZcjIfhoq0Ph5Eqn0CNwrp
605bVjRn8z0vVFGVUH2ZgaUJbiGAgI7Ku+nbZtMFAFkQAmO4svsZnanI1iRvgiuZuYET2E6WU5A2
lmdr9WBMSNIRAxYNc9AutJMBZamqqJS31x4VQKsJOsE7QbFpC1XR5afbuu3P9dqUCeMbSRHzBQeL
uHdyPw4maZHNtAWiYJJET8DxLufUZUIGmKOFig8R+opcHEZscm7Tk4MXZwb2XpvxIrhDlOVoNONn
olhAV90klXpB8Ph6gbBXaGXJJyRXMqwZ++5SbxHx+Q6SRgaWOXkNesQzyk9rcHj7Yc4OgYC4aDwE
XjkeZrmtilkDlds/YaVuSzxWqvDLrd6vam+5Pk8FyGqlQLEM3ow0gAf3Z2WqP+2VkrKtamgLJu20
QSSDwYCoRFQqnppDVM4zf17iunowitFPm/rnjqO2g0i+vprg/QDE0Ts2qQ5JR/m20/a5fHB6u2eH
B7H5luPHsDzCsMXN7E3rQMQC6ypeAuWE4NSg8l803IZD1mjoNveY7cq/d1tn1GSZ/23RQklBs4KX
mdVba0vUfguQJCGwMLwvgjEaRrIUwZXPo6UlSb2uUfv52mlIexTwhk7VEI8EEXbhCNwKkM4SEoma
bZCRtIp0E5xoA804P81+U0QNBs+FdCDQf/01vcc4Z85LKUqPicRrmx3uRN2bhxdCiXkFl6KXoK6v
1zlH1AKwpfz5uPr7ejARNtZjtUREw3RganWgPvVkTV32lZWSb8d892xbnZDK9xAbX5oAC/wFSs2c
dEgRp3PoohJRYIjkV3iKXU4ysHNCu+8VDavHmj7sXVG7TcUnZlqrYQ9YUBeW1yalHHn1Oho0wRYj
5S0Z0eoJpMHeTGOvObjgu2NfmujfmTjF9KXVJBjBJmQi2ngcmCmhRspUB3qd+hecAu4KpcDcc5uA
cqvqjdp/sPylKZi5fTuXdJrUTSPGh8Ob3+Bqjoi+oQX6e24sVtmRjrS3vUNMiejT3wengWxAxRfQ
9tqFG1gj7RZW7Ruc2MdM1BFchkttVAHWuJtbO9jaxXh1w/pmiIVpI7+65wekXga7g/z0PGiX1sd6
96ZgiOwo312VjNJg9FElIgwIbZOV9PqaaQolIT8NafqVVPiRu3Xi5e4xBfnD8LyRLG8EQM8m9YM5
IahzYSy8sflW47YEElW/sO7Db4jZnlKIMrNFYwVXCbuusA0FTSGK1klHUtp12fg86sV87U752TSA
ZodqICq1vyOWXaxW14JnqqCMomTG5KEoT59Gxa1NUlf8A7xaBKpeBCyozeaiA6zZPysCO+M6wJUh
8l0q00yZ6CdfoYWhjQmLGBMu2SEw61KYxrRz3yJ4q9kbYPPoYOp4KKXPQmPALGwemO2a2+UbE9Ed
0s2HSLeVYzk2RZH1UFlGeaMEeRH0KgbAJaTMNBNewnYf8I+IdhDlZHtYQn2xIiEnBJkubAXZbxmb
utnHm5Chg9AKX84ohTfXML64TZnfiFVmkKl8tUDGbrC0vcYUxShswuWm+sT6XMmk91gUUPF60ih9
DQ6waMddNBvV+65s1SGO2ElPDCHuPcwXryB/vsUjVBu4+gpeuSf41mBCCNCMK1z/brERlUVbHkq4
mW2e9ZXa/HOtQim/F3K5uY4fXK1cvv+ZrMFuxKOV91WFX04+eLlwtcYEk87I1CTSBp1bJrKW3gd1
txPFeySPFItT+tUXx18wU9u8TH9GORusIaLgBO9Y+9g0qoSlcWknvMY2zCaqjrsO9R2xl6YvIv9+
MHkk376SPUvQ/eKHNB0UsAap3yHW+lwBKrWGp1NtMNNBtXm0A3R6qcrkZlMxi3JJvZXAMqG4gGIE
YrywO0KoFdF2T4oGf1WzrYDLJAShEqCtuKGqpybb47S4zyubeetmf9KxuwR4fE31bCUsEXrXHuUk
ptHPRLvEgbu5QiBwziTWcVeFaMBp7AMPNIuElBjaFi83h4V2qIOpdQMi0DHsVVDjpjdLqH+Wykhf
5z+VozvDRXtBVatlLD7Qm7FCZwTAMARC8K+EVcoF5TJvktv537lZHJuh17BoFqbtx4rmCJZI8oNm
FJ/tzvb3uoPhGzVxL5FFTi4pcLtilS2Ph4MZfDtU6Vsr11NSh52wzmfgEIDitqace70hlgnX1sXK
vnQMmXEHANcDKTDLvHwxCeXQ+oxNZ/ZDk9Rzb6Q/uxbFSEhIcd6KwZdpPJpk5E/hzqEkC7ZoCHma
W3QzqtnD4ZSZfO+BtmH32xXV8Ttu9oWk30x46oF2lZntLLvsDT5TFoFsPpunZjt6gzzALdGAc2H5
5o47mIOW0f3bVvhimsTd9JhEtT4YXT7N/GLp92yOTuGVdvaZsVHeheZ6LzcJxYuQ18eHR4QDPk77
9f4LNXFtRf/6bhYoxRqBOyWtkuf0mxGu3ci2Vuc6NMsWyh+vdPOpKuSNfLnhjkKdPQgLeWUgM86v
1dRIXXgABnoQ/4azl4FGGEQpMfi7MRG5w1daYqY/XjELyJprz0+uHcmhE/9vBw+bIzmcK3HMFVzB
f5zrPFOhIZYShg3oVlJcFuvBrlerb6JZzoXDId9tKrA01zhM+E9Vu+UNaFFk7M8bCWHAJRGWtcN0
tWwXAFIGvEoepeECOQD7Dfi3Xre21pOqJRIQ7+ccQG0Z4GEJ8KfyC8Mu1ksRd3gpdKNEW5yL2Czn
IF8NdHl9Ty+apv4CeBtnZtIT5rrzY+Ljlfp8yfK4kK9EeeEiSRSy7IP3JRyX+cPOTHjLO+0mj7OS
F9FAx7PFz+ZaOTayqrVZoF8arb6zpR/OOLQ2M3G6zuuBvwyfdA59MMx8Sq+oR/XdKqV4MlYedb1Y
V+ZBiRcXGtNeR7q2zAY+Sw8PVUz2dXaZmMK5x3zrhruZGCH9F7gbGUsYhUxnvEx8NSrZquGNjovH
jz+5YcZoCYojJ2sMq8o/r5YrDMnsKDRVaDwbB7EuFtZTRc22ONgJQcrEu3B/ihCOn49q1dWEL2rU
5Rb4YuUXA2BWwF/TZYbtriCb+4ccC+NWPVLtEs3VVZZaWgofsVuQrgiJasj7mPAoUH2G+gpCPtzs
/0dgOQ2xOcnzN6uP+8hinoxzAm65GVOASje5Nn7pmn+2RS8gVHBRq540VIkVPo7mfQrn3zEQfO/S
8R0I6pIE2tyTrfFBbNKB53CQgUvUB1oeQy4ufQrGRIFOhE++/RI3PqT/81IKeKPd0dwmwpzwPlvY
uWotcnd6x2IleLe7GJ7erE9DmGQhZO9BeQRRTb13sOImaiT08K21ayibFmuYnP8XW70n1TsGoVmt
PeKne5rZJ2YZwR6kKIv2p/U6+6+VBHj5utamGFWhn2jlkJHIEsHkmvx5FGDKy1aTTtegcTjIjkXs
db7ku0NbEGZ3FUuid1FSw+FbhEryc71KnFX1DGPRGXVU50Bfk8yeaeEAdLXlcoVSjvrKXaHE94Qp
KuukIMaH/Rze2UcL25Qhel7mfiZ55aH4xJpJVVdvhxMd0lvANw64OL+9qoeoHBza6/gEcxl/BeCR
XgibfPSNrcSzdzmnQCpQJ/Tf4VHgZu2UeC8IhikBECJpaKbOOHxJBhyYywji4vMAZKVCligAFYM2
QMvmXNwmydKis31nlz3vI86XJAKaUkvI8ko9vwP7FifZkkKOyANEjeksnztgykUQUrpzo5JIkEOI
OBPl7xK/zQZki7hc6GvRUnJ4CbIIuV0+5P+9PBy8cpYnmUDk5mlr5ylF7MENxfdi0am0h/V9eaAt
c7rHMyxST8OGLVkMzSSgBs6oRNMiLNKuXwUtt/1fXiOJKwNs+5R2iF+sM8uy6bptfdfoa1PFE4mL
mBYlZ3E5kEuj6zwmToIdw2+2KtLT/GPn5Tpz+5yol14ZXSRd5uqdYEr1ApU37vatm6W8sTvQ9N+z
miMW1wiwuf4/+RulTac1TxPL7fiYeZQCLQimr+As9QnyUxYgx7Lpz4pFLj9XhxTOA8tGg97LGlW1
iEt4O/Rx8kvBZRa0xuobTVOLI9KcP3zmANqAYltJ/b/EiD+1P7ttSndsPSQcQmYk8cDoqczaSgdS
Z4wnH1azBURlZjIcdZCBoIT9V1qwns9mwt2Mr1Xi/JLhSMpEvwFIAVP38uFeQeu89DD3XD24MOfT
+Ufl9R8KxoRGHyvh0V145w1xc2c7ALnFIvZcoBDljKl4qEDEFJVVgNvInE/QlvLT8nEekh4cXu5R
16UOmD7vk8706h9MuOCGxqNRJ8ELfVOOb5uQluKWGgBJRmklcihRcBDgXggOsRtYpvvYbaoTyodw
qK2b242FokcVzf5ig9e7yiAzIU7RPt1oHJ4S7naka8qsz6EMs/8uan3axV6yKeXX+S9BtIYYJCbD
Xf4CcdFL4VFM5tpOfjfwNaFzn+Lr+bd9ACWYH84tnDsKK7PqkouQ+SeDlfTe3DfobDs+sIHQA5k/
+yzr5U99FQvCkDssq9WZUYPKW29UCZFC7NfC5qTzSZ6cPu46cthKQS/GBUjS+ViJUMNCYjKi0Rm6
eqyI5x8pjWno8W10pfwy2id38F6kJ85uBTXrOQ8YPjsoVLpgdZ3oBo+hsECGrCSMv8em+rSUjn+U
BvQVIWKBnH6BpxhJ3g6T5xFCyT7Au23x5fyvoEemko06XnKCYHaEGNR0dCW9X7fG5648Td7x19wF
3JVtFZdP3uL4wQLenHL7etxiIqpDhjL0STf/ozvWwVP36iol0S07BgCwYAXr14G2mQWYS/XrEqCq
JlR+xuFw0C1QaMFJiubSKCBodDajovHglmYA+Elbe/pDcKAj9kJPdAODWhYET0rP5JjBUOqiOske
wmBEPlxRugaCDG8w8vzycvZ8M5dKdDge2cTSZcGNwPUQvcZaf6FomK8FlMVk8TJHm3m/ma2z7aks
mDnan7s58WT0GNG7R2Y1iRo+v0l9SHToU1yD2qr5+ZJ2ibwNMvfukP5+6hsd0/Ae+b6W3OfVBJcq
utHZ9PgkYfpYPkYY1ZNysozVQJO2/Tqo3jb2fsKsPDPKsFGcHN8w64lrtal8rmiK1gdkc/rt52vu
ezFeY1KRZBotDtTjWi1MNwzShIF+p/k8a4S2spKnCTTSO8evCq3CoXunCJEa9yr+P1DIwnraJcV1
AHotOp5YTlvFTgG146ueiTQMuo7vzKpOJ5XOLWgPTD37I4/x8abItz4hMhiQv6bjKMa37xJYXrUB
EGZBoHTDoyExt0yL9bKP5h3UTe0jOxMfQHDTcHHSqlhMonD5jNMR89oDwtGFjMsY5wgnWYVqSvGD
Msy80wF85J1VAFeFvN1OIlDW8vj7f7jlX3jfn+v1u1sXMXzLe+wys22oFUC80q9H/5DRNzRJAUL7
uwMFZB+fGynKa0++abjoGYSyPVIihWgEIYg9v8Dq7Ey/mTQjF4IDUu6TI9Liy4nXjOBT6TRJoX6v
mmramHFKSIY1eJgGaFGmh97BHlHPgmsPuonvHHPfpw/hQkdeEn1y96tpI6i/IEaqPdTk0s7nY6yE
NBX6FjKrz6Ci0nudA5EhDBpG/9Gh71oh+a3FLHDoSpZlZsY2NtMfHlI5bQ8mGaGcdLLFCIG8hAlT
H3rLftNYgrbIDKhUUaxBVozZXSnYjGMbg3RRjzS2SkpJRUnFfYLI/F0JQVrta4UuOvS8xu3idTto
zqnxknQ0O/5+i1gmjs/t5zgLeZ2Ip6CedepTTGGv1WCtmRsk7Qt+bQrFazHkdrUYekTwWkcAGDKR
zewEoiNhlXoZ0Pjf4vfRZ/pfsyqaqCP9Y9JEVCbaGjE0KpAk1oMcazYMQgSqLZfLAo2rDMPWe0nl
RNrfJJJHSIozbxqmLfpKuJ246z2cmtj5T/KWvhfst7T/9TufBP9M3MHbky7w20R77w3sNgEPzerK
ZWyUPbGkTy9M3SxHwYTo/m+1WGsrsKFEFVgLlI3ExGK5RyEoWZtX6kJRIPvpFFX9DIf8XvonG8Rg
f+fne+7CO9B1CbZ8BSVgLLgQhSea+0BXBrGZTFTjtRqHBAtJPybmTHGp78X85f1QzygZk2kOwbp2
KrQO9JMz8Lfws8ynKTLaruicHl2TUpZzkfiNQ/daQh8dOSxWroFTU4Qc/Z0A9rw6yyG9zUG8b6dK
xKQLtNP1v50YFlhmzt3eNYS5Y8lGCIbjf+onKLeQDg6E/inBvoo5xzTvk8RZs722WZKfQkxLDaDk
2LfvkTRHgIvkyPFgY7hgm74QOXLkBuZbZ1busI4Em9wVLF3C+Ll4aESGoYvqRKP2Viq70o6zfMkm
MHNPzDUcdv4+oD3QUcno86BujKs8pn5QmCsOxu8Q+54JEJprY+SO8gyXhDKXOZPpCrqqRhsCnEqV
lDDdsit2WWg1ZM/4ZbS8Mlua2mtu2pa9gbF31+XbmX9Qkqih0sj0kfkjW8Ou+On9ltBZgwaV1CnG
BisJ0XdNDCJGln5qz6w2maQy580rpR5X1UdZ0Np1nWSAeF0O79/92zU1ON+R2L+kXCZbL5gdb722
0qyR+IbnU0V6nG2eQfXri+BUKPkQ8rORYjazXxVV43bJeS03YQaMdHidhhkqFxD4QtK16Sm8wkOo
RLmUhpFpJKkkZxjz3uC0GkVJK3e+ySENk/UsP73RkazdQGZLzlGOH1rEIv8Xq/43a+8bVun+f8YS
mOhbvyPZ854tk/BZrKIJehWlMF0Xmwv/Yl7l1MafOcOr4PJWjBsHNkHfsw9iK3I+Woim2PZqxUnk
d4pWcWlwvAIA51HyVomcWFDRTGS/sDWdtu4OIsnsk4k7ElhLvw9SHtR2tOsuGog0FfYjSjNlvCX3
vzH0BqmMScXdwHgA2CP+6pf0+9oFzg7t6UnQUC7apUf3jIJJndG0vGhoRVHtYUWU+AtRQ3pQnP5H
fCnEOGE3ap6CWpwRTrVYK7wMb7JyrcwXusWny0lBACmHKD8X/ZPoZ1xdIneWylVVeSf3Ya/A1wYa
0pvAQiiPCBTLITUIvRV2bwTEqIW/8ysK0U58CjTNWsDL/HAIlTbSuRyxrta4DqwgiKEOwnAFc7+8
xW+sbcfkC43zsN82ihGIFK4bJCIp9Yf0UeqdXfOmKj7EAaq/UgJAhUqys0xqL+0CspnMBtLKZalh
P1/KBVD4bY2z/YPrtxn0BeUjaR87vTHBl6R/l1cLV8HSyolIIsmDGk0uZa+EXdse+ObO4uKTvpb3
I8T9fKlKYzmoh2vUX5ue+vQQS0Jt5ynzfoObXJCYZqoRVkh3aN/JNpbzWgOZumHQ4jxMvaNDrml/
Lm8CDKWVOOGPMWYdp1wAHebI2b0ucpZo90kbIfts0wb+MPD5m5tOtYoR42awjAEZ05TOC7idhmNc
EZo7fSNqxeLeQ3B3jz1cxWOAq+tF9XlvF8EkZADSZIqL0F9rhLFS3nOwL4DCcDyypP/h9PFFiP27
sEjCnzjltjQ3DCl9FT3738bXPo594i/EQIKzQaYL8J3sWq+s+Y6quHOxmME70yLbS0LeFJJIvuIi
uOm7vCnt0jYBnDreoHxcfqHOXuLfFoe77ZLdiCq5wNyrSmbOOVLoQcZo/rdtFz/snibdP+Xim7ui
/C7Dv3yJRu//rPSqKiOSKSmsOOpwhdMUJts6GlCXEAu5bjT5EVvDboEv2oh3jSduoU6FWyC9MZod
/nSzWlI53JNewi4Z7+UfH+UrZsLwmZypdmMxDH+NS4tJ2DZrPL6ECbMwSRpoTQysKnfCIMH/eqb8
65LmQqmCNhUcvkPE/t1VVecsRVOtxlFZyauCSLzbKfhiK6B9rNk88VVD6Lc6PUYwTGOY6c24fjV0
Xy5zFtPTOi4a6iL4fV1KguRD3YvdBd5YO9sk4lYDG0uBtsUk3oUz3W2eq9t4c3do/Fv0kxGUKGdF
xHrWiDgVdBmMWQX2hbgC7364R8PfQE04fcPhDFy0DbPv2hL+SYmO6mR6aeHDzUfwhMnOZCzyXfPi
okV8bdu0W7qch6Cnh10mLMPz1/umHwyxxaA7Q3D5uA67fmfvEAavCtpXjzP3mafhizHw36uf5D3g
R7+XW1D9WW3b4f0oOrGWw1RFbIVhj06dIhs6fWEAr4f1QuM8/taxgfYNXmBghLDNo1Xeb+zJ7qQm
UTVQfYLr0y9phMrBpWrC0VcclxdiqtQPFjFajKwbY/Rbar1uFSuYvd6nyJYCTpLSQ3SrjnM0bZbq
AJi0dlup49NS02jT7psSCk7Duml9Jkrj6vqAZNJdDtk6lKU6AMwOy9gygm84jSPxPzE6NEoM4hXR
7zTZWAbPVbAg8TlpptgJsDOTHu94iSlJPxccXmZ+HX9RxAa5sjZ2rivZMZIMcDr79AMt2hVnig0d
OR5G0MRD+CxlQzlvR/U954+fAaGipShDbhUZWS9qNmFobs5VUbSCMAsqmvZsAuP4X2Sy4LKMpuFE
pQ7/oWVDDkt+VO6OUPZMTGdN4RlaqqsG6XmXpXYnwbv2ZwLdegAYenUvF4OG0h0vTHAYx68lMiiL
nDkJwwpKWidQ6pqQZy86s9p5aHrtK86cyqmzY5CHmQOxd8T+q3SuCwItkj7wwj4DijLFeAJ8ElxM
LmWajPQELMsbNYlUZTLfNeqcgHOtKzeOZL7y6YTXHhJxiuK38JBUE5svcT15++JD+wBi0J9Ql7G9
JOcS/+feahZ326qa+fc2Yn7wz/m9eAtzVmY3W29uxneovBCJN5RYxrDVxLaZkQqaWrWMZSPuPehq
WPdAhsaQEIHkgKYi55Mn3SVN6qZPV9T89wNA2imX69svymagqIJHv7bv9HEKi52/tmoUPS42lfGt
ANAaP8JVy9Fnk941Exbdaxq88w9TtG8ZLsvkrLnVDZjjyPABWtANie85PvKiyKAkgxgJb3rjWRAP
kI9syf6jMWUkJ8f9KZEVx9lY/17nG3JN3TQ0FAFMie4hCPy8/5AjxAU3NkaVrEHfSE4lB7FXWfVt
RH5WQsUeU0n+mJgNqQhqqt71T9bZ9uf8dBoKv/kriykOn6TW8hfRST9DHdzvjeK08QLCuzzTB0+k
zs4cI10GcvP9X3UX7Oy8AksVjY0Po8cr2ZH+0idbkjs7BfpCLXlV8vYz+jkPrbGGZI88JSpRn1ts
NSTP1yGgg5ZLCo0oNjbWlG3/hzq0oEm3ZGSme1AeYm/B14tPf7borBNN9j0UcTmdeyD/gfW4qYr6
pVMmdx1pQKu0A6C49qgaHXg/1lXQyWvukN2jUvfAV0tt+z7lxqt68veO0AJoVi73cgTNQDR4qQRy
apLt5HJJhph1g4sqxxXeQ2aleWC5d3ubidEF1f4DrzSvRhyLAwlntINOdBbDqReboIFO3iKEv6a2
xTjXhl4SMa5p2CftMHS3/0cy/YG0TSElEYXOq7SRZ/rNBPjqdaf0OpJUY6IEaQp2VgKyPgTIi4qu
wDVfNV7/m+7Wxia2XhfRfzgS00ndYLPHTWVY+ypvP+H2K67ji4vwW61u+QZD2giKVG7X5yHgH/ZY
Qr7sDTuOF39BpqqkoVIPw9RRR18S/ilqMbS3axg3AbGeHu3wkKF/BN5xDyyXvsuJKOOj11O2tUpi
/xKKMlwMcOwCZAt7gDvA1kFSIwaH6nNkpzxrGV1dU8SkbKZwOCqLs0uvt/rqbhMQW14iwXd9WFD0
MT6kH3kr1bcMWv4Ga64a1tiR4OEJMJSb88Dd/9J7xo1Ne3oNLplJ1pQjyPBOA0EH1TLmn4xGt1A7
d1rUzOnc9762t+mRlcIuOWl5iM0ovPtvPEa8W+jTDeElYD633eWPnN22EyzXBCpJ3G/B3OBK/Ejj
pHNaDlfkwwhID9uBQxcxnofBvYL3mHmZqS8gHTCs9We0RZqo0iZA2fs7+72E7qXItVoWVGQ0EnCr
XTXeZnOEQHd+ix85z7qvDIs7BOPmrWKJZ/vmAF6+KJOampsvwh8OVjQHS6AQuIaRS7uxu3BV3gvo
vbghW6S0Dotxm9N/E994s3e/VNATsC+c0Vutdq3IK67JeAYC7xlZwWye8AAAkkuJUQ6QHX85lz7M
9FAnYW9jJzKCsaulFDeImhqIlW3RVZvFn4+byT5MUoHp6opDlFkLW4PwmSrBVYYUdCQpB3yonPya
G713PpfkwF7M5PrtovJ1NfxLTCF4jBo0UEZVXjj7yxFiSypIqD0dabGWv8A+/suyG7tb0I/Te5o9
2PsUESpUINPfi7NqxMrSUgpijNbK0O/qigUtoD81XbnVr205Z7/pI4PeS2yLoWygFr5dZ/PTZd7b
QWVmjKmzAfHmPPxLbzP2Uh9OyUSvz3azpS/YHz67jFkF3rFdw39ybaBSMcKT0+nXeXp/ZbiJwi4n
fSpFpwN6L03nP5MamS4KCH1J9ZYiCa6CDX1AxXmm9RjZJX9RysTfZGaF+Bp1nMjpIWdPTQy0pluo
8LGHT1DjgtPG3tDbs271Oldb+oCv262pZDgufIjMf7KphuihiRcw0TLeVdmq9CNs1PiIsB+6MUVs
tqhymNMdeWoJyoZWcsXZeX1WxY6DaT1kaMO2B46y2Sh9poT7dBopdLkFsE/inTn5oDWSpWPbl3T1
C+PwvBr/qq/9M1hHoGhjYgAa2/F8IluWQ+K97VgRsrBm4699jwInKd+ygwckRMPBJBLg1Yu5UW5p
3SUGR4h71LsmFI9KAnHst/36CLGaY2c95ra145LZMn+J6xSX+yK1hXectzmyWewDTk05lr16URyR
tREaGZ0nafWZdGKzZkxsOCtU8M7lxo2MlEzM1Dr613YZ3LVwSNCpaUiT0+9TwwlDAFLrw0XDJ8/3
bLiICTFqLRAMTCQODo9Hnd+vLyCyfeZspfawwGGfUfes/25imPcFLaM8cQfZB/u59yNnGzP/BKeE
u+uYN3MS404r4In9qX0M+vop2Em6l1OJu9iSno/26p31jJowx4dmoNFQtf8eAbKGQ7zxEpdIIzK9
lgyt7LZYmZRz9HjKS0u2ROvlmZSOWILi80U8tSboqS0ruO/qdD4+wh77aThxlLIH/NNoGOu3gRMZ
MtDQjcT+ak24bYrTFunbxVt1ncIR9DJo3qttgR1EinG3JRvA+AZS87hi5H7t+WYAxEAdOGurUMAn
jsOOHzeX7JzyHAzZ6qGtQ3UdAmLi/uBx5yBkizFfXF4MB0V92nqMjr3d5x6atDzzjmMZ7o6yTf3P
HiEq5EQc82vmK+uYtyQQvuMVfY1M+O6MApOfjOwdQRtlbRJlowUxS7KVNrBmwV9Cwl+xkHiHKHRV
JXDt5W7aQ9rTLJUPerZnIGdU8tkCQ4LEjglPq2IFolVLg3in0DdT+mQsbJoRLPzVy1hYI6lKZDuJ
w6TSBKiQ9//4nakiMViJ0Y5VZNVDpslsoTONNeVwJgrzwTwGv8XUWlOVAvdUtjL60sXi/iWd96x6
NX8tnEAwDHD5ykpEKqWNToeeuX+XchGjN1HnptgZiOjQz7kUiMGvxrFtzVNTsw0Z1q4tAONnEKj/
mFLMQpkIPqHhSWx29cZvA82e3JPARvn73+N78QvvltGw4uHUhsjBiy8wc72cNyRZYdt1A2HpXxC1
wImZ8Mah1D+TgmXmRl9mfl0RBZdxlWEwvuEHUDXdMN68y7Gfp9f68fcM2yJUvwqBRCE8xIkiGOdl
p/Uyq9zcXatgUKn+bZQPQVUdc6ItOpqNuDfxe2giptS35szp52TS9aC5Ti+T4EUPsiO1t1xXMMQO
Vru37brGGTRkDMSjNrzxCNR6JO3vN4dkAs5t0J77qJk5PJ0c73SakfdrABoZSLAjbAiks8AUX6pu
0qa7ci9IKf8ytmFKs2/2EG0F/9rba4xP8WCxmILaXGL2U8bsbHduK8p1Yv/NAGo4bsxN3B7li+XO
OX9M6lP/qO+QWprvWbYHLTE4j6YNDSlCFXZLEBXlZLwdR08IF9oHIFshF2GPTWAMzRqKKGDQWiu/
Z9W0xXCxh32rAnDhzKV0eB+eZxNqCeSIHUhQ1AoT28Gvh5udoO9Td2k0qDNB879xAKdCpA7JxGXy
1EYJrUol6PcmcwUWUGpwRrfI8M7vIuZD8n/dE9/Qq8y2HQ5O3g4yLzOPfmnlaKgF5vTAb/HP0dny
6mgUFefz7qtjnzleLvj95uKokvoCTk4vJn9bOLGW1MCWaitAjfb+bf8MNsuoPxd4t5c0RZggInAL
J6ITKwV9subQPCWcxnkcfKPRThT/kUZAUYPQ4hmNwA46uzOZZlEV1mVqmz8pRtyIBOYikKNh3K+3
z8bmcZ3gqt/aUb+03kFUv3u6nO3uRsEkjQDLpw+Lf3N+FYjP0bEowSR32cQo1v76DP7giq08t7nU
iVJgKYtsCLYrX8iTUU57cotHRlusEILxO7XBl4s68p7P81u9zlD4l56fs2BpHgb8gM/w/iwMl6Yn
4V3RfXUrGGGFvQ8/GQpJLPgiwD+HiCBvTbTCts7CM7RZgc1LqFebFzBpiBG5zT2wnUWCoeiYGWsh
/a222QxH0kk1GDEggfqrzDvi4QnjOnxtibVOu9pDACBvhc3RDDRRG46MevcAT42ppFgk7BDmNh4v
y5Tyc3Z6LTy7lqLx+Wwt9epZIhsvw6rSOhZVHLLEXb+mixgWWRr6/FDT2U9DpeaWNXJ399ub8Ksy
wfpmFGOIn9dl38gCLruTt3hJEc1/kflPaj71NYxnNc6EEackNZhK0uhwDFUxOe1T5cDrtlZm9tVZ
q6Ub0MwAYC7eI+naeMqI05PbVzXJeVin8uymvn5Vokgy2ZfAwXW7dNt2ktU16aaAl9VZdN8nR9LK
iTtKB15z/IB5DVQ+QuXzbBWfOEZIw1fxpqvZbpmHmVaQX+nS8aWsAnxMXfpyvIIit389R9asyxoT
91RX3n+cv/oufhEZi80TC0XwO60hkMhKgdataxnLyLtrK1JDAsrgQNCzA5RuGs34W5N5Nz8KAA2c
ce/I4CjI8qkbqA//zW1xEHjkdkk6uH/qdg++PmgZlovys9qGOorzWimw4H9rXycNx3c9vT5bVLNl
E5INh583SRp8b5r0fTxfkybqSL+3xxwkBWbaxd2Rnb313z+yFgBNgUqLTlFckTMIO/AMNDHE4Crm
8+ULvXhDQmA+Z89ymhzsQOjkRwpYRHN0rFTneuD/mxLLiVs4nIzrl4k/GPaV0Eo98xQyYiDVDYUB
F2X5sVL5PYFP3saUUPeUIs83FABV2KE6EpWp8c1Gb4yqmiWbGjAaSTTPGFKhIXOwWTDYUb8P6d+o
hOQxHMXm87A2obs23dTfNJdO9jYkSfw2lFtikoaZJeBu+sGLJNxCf7KcD+s8UEdXPRA7du+5H+R9
xDM3Cd5NmhWTdD+ncn7lndaXouRWzyoadP49cmyVtul0AzM4stEiPB4gRUBmVo8FHJN0jGivkvn9
Xgv//JivARUi9Mnmo1OUJ/xDnqbbPdzrIzK147Zwy24nXHnE4GSmuIB1Paylfxbpv/DK/zTfWnPU
cMNMxv6Qb2B81t44H2Ow56C+QSDTXUby9jIDMegO+ZD/Vyz5RjJZ0ib/iqe64PoPhf8S9n0GbQDG
vVOxoQrqNSrojYykmy0cd5sdQtR2ht1QvbxWqbqmW/V/SSvlzj6kQo+Tr9bhPXRElEk/1YMdmjrB
4cJTlhc+lPYp8thEOxNnatHLwe/qdRSVxFQCFNgJfPpaxkYqAhmVDzm8/YqidTTb2IEyOUs2nJoS
eUgsLG+Ddc+noM5I6N4t0GH3EUTxLDSWqqSj39E9WEngdYjrQ8maT+xEbmofVSu3CU3Up+nvAlOz
oml7mgoYdNsBJgYZCTf5kEwknVmFvSMq+wM4RhVvOdIg65N9AfKPE7KkUjMj1M5Z++AIof6wRHSG
rhKIXEwogYud499lT/XRUyWkCu7wr7aoW+B9fzaY6Qe2mKYOgRTXDi/BkJd7dJjunpkDIgQDkeIC
ZF8m1qv8dTymjVuCRl+RtPZKdf2zuaGIVBj4v/CNDM755uKD676UxXW5mz20zervQtGthoJkJ5+X
LdIMrryEYA6jjHnqdVLaUnryNXr8fSFFPUYp+Zi3jZ6l4BKNnu63h2HfqlwYBmkWFxUQBoIl7Lgi
pQn265RjPPns9du5q9cKYi7RXQBjRsiWqTM/9TPbpeb3C7kZLXU11TVJgZ4TlyMBZ2nwtFyef0EC
RGn3dhjDK5QhPxJcx8UsJkoXptW2nAsmO27ov8p+MZjF+z5IFUygfG2/8INHy/T488P2YBDHleBG
tG9bchgMdsh+1yxY87cwHECwYDUc9PdpZ4QBCN7+AKoGErHIBa+9G59180bCX1YjMA88v9wY9k/J
e3I8u6v99ZZ0UirmOGdZOyeENH5BYOA97OTvPxJ+xw0nCSSziMAuhbhUFehicRDzHrUZrFx1ZKCH
4wIh+AZBjoZQumgCQM3PBR1yZzuFSbjLPGs21Kf13EYktCLHOaORfmW9E5ejeTgQ1HE+sXSHFbkQ
vWpKnSjHGzFSGMVJ55Yb9Zo3Y+FZdJ+N7ilfnrWp0+9vxRIe2ZyXdUzg0FziOR+3hs9zBqq1IkLu
DYO7uQ3woXnCN27+W8PXrjGjtyV2C1ljbkV0dj+Fl/xh852q8TqkboIug+Mr9fYxIb94HcnJyKdv
7DgabQ5pyqUyeu5Lwn4kC34hEw6sDcz69lkPF850ApJjGaIrNF77odtjYDg4At2kLEAYqZu8lzUi
Yp4K/xIakaUPs3bhT2cXh0nGuIhCiLvbYwl/YncqKIqp0aLN8uRF2l4jYAeogz7Ir7c6BUC6Y28t
q8//DEv1dCm8wq5cFRP0od4X8kzwfki4XC1wwrItQJrHIw4Xo+JGMwEiRyWrFDCcKF1lFmXxdM5b
UZJmgqjyX7VRJ8mCOElqQctsN0G0NV1Vz9njG45Rf09lXzfZZ5aTBtZt8r9ocBPmR6vdg8gHnpDO
EwdGBsaJ3+Zsh/kOKp4Dwk9IBuC+cPBG417E1V+BWnH3CqcwQu1a2qCGKc0tfC5X3fP2SmXCXzCW
QUiTYZJ4T+OvY/iamyaMjUiqlkhDlxMt/rOoDq96n3VJIg4xEr7FLXzyeL0aFD9iILsm0zsfYM1N
ZaHJfo+wXtirfWlYiOsnyryeMkt1hqNlDFK5nTLlA15tcbYYsL4ETfDkdWjxzjddqCeI9epo73MY
bivN8zwSN9QNHQrTndM6Qv8OkifedyIida8cnNMi2UtI6KnMAhNZUeWjfAmbgDptfVJyD56JY71N
14RU43mjxnS8n+HKBRptGhUliUaf/4kZ4sQi9yIXsHutfzkx9QDATCx7u3CV0aSMugG7H6fL710u
Ah24avM/10FOrMyd83qQ6vYi6mAuxL0DdPboZqd+eDTGoSOYe6fLZhOV//cxkxrvouMHfoTQjtXM
8CIGMIl/PyMa/LKLeOYG/r1WO/cI1yNE/92m6hyZS0YiJHrcEo20QhOI2WZD6q3VQnx+XGgkW7xV
bl6U7H6mC1EcgJzoKqagP/V1iYMmsTwlOx2YDLuJ8hwl4KEtaXq6SbsxAZ6kFde2/m4r2TZUqFsk
YGOHcgfuozfQDPff8Gvulut0PO6zQW4CqGLYOjqZCXz9AZyDN/jXy3BvL43cmH12Bl4FUvmgvh2c
jVgwK8lafKyDX8OLnj4hcUUqmU08U+/mBBe6iYV4ZE6cCznyqu5DaH0S3M8UsUKitEO6KfGIVDEm
wPyH4kMADi9IfPb+1L/V2gVYAhILDcPncT0eNmeuzmjLo4eIjY8W/sfdg5IlwWAgrwRpM0T9DL4y
PiIgqzahnt2qgikaZKe+SQpoiqNEqxpEbViUSrOKh8y0Te5HJn0csvrmIl+2IO7WHGv9JRnhubIZ
Vq39kbioF7BpIjCenH3dJlGdAdU3Pipwx0AZpN7TpzOvtwLBpUMtTVj8o74hJW1Q1a6eflmf+r3I
+PXKXJHM4yJw3KnDgO3OjuOSVjwAvkLvBTGG8b0B7Mt/zKG8yCszCDZeZBdspZacmK8vWJZMZxU1
QpEoMGKFeYuLaTkRH8xQDFRE8git9lcVDXOEuMKwzdL90YUyH3BXfe7T1zJpQXO1tG3UJb/H3Co/
B/+Nif9O7gEfb0XeytPnrlR6K6w1hgRkIzUdfAQ6sEgIbr0zJyijGzhaHvYEdm2KRdngYPoAS1Fh
ajdkKXHFXoiPv63DbzbSUVEIqVm+QLlyKvaKVpciQA1sAUpqL7L/zMlqs6tlilTunoVI8ALp/Ltk
HK+M2okvHHDtNsOon7PmFMq8p6bZ1t7JEiC07U4RZ6mO7tinCRjluRpDrsVlJ3QzfZ3jeBqOcuqo
7qMpeODwcdLXf+c5g+RPmS1Q7cTeaeS+rD46u3RhlkMfYRuF45CC6O1BxNrGzFBTT3eGOulWbpit
XMeMWrb/RZQmmhqzLADhFHQsINKbC2i0R6ZJLx2Ju7uw2AVYzUtUaaOcbcCAH2jweaS2M3XstYzx
95xxb/gr4+RdUdZQXzb8X558n33z215TJeFm2OlVX9U4pJezYL7CQHgJwVZ/gGfjG4tOUFyB5dgJ
St8d3fR/laVsqJsWAEvWB4rCHDSENG6BuIZS3UgAgIeK0RL+oBd2FxsPYITDzLXoFyNlaxxnUSGL
vySTVkYq5wqGEJiM49BtQT4jAES9xwmOx4hD5v8uf02P4kQzyO/h9IerFxQNfPDRgp9ZU3lmUdD2
dUV5FYfbgYk0PPQCTH0nduv+JpPpWnwSAHneMcourUFM8+sGM6Lw67GyK+9ZdyOl6VdyZgaUup3J
JNmKgSYvV3BaBJHm0pwNXTrVVsWbaUR1U8dAfyxHmz6xt4hZ2/Xs7Br5JMNVy3ToydOChzuv2ODM
hvLTb8JP/s1QRrLzZn+gox5kzvB/paI5VgpLd9HkONFtCJ5RSaMxsEvf2AHLNFfEwe92A5OH8xwi
kf7fVbofs9MaJ/MPk2mLQluq9YLBMovXYEU4fY4QQWtCKgJPC0AZbyEpCzyNWOBm0On2XeahDCaU
r29zJoLK0DAajXMSSD63V0+6AQHrJ0XZ6/iRzDvXRxL1x2NYz6j+uLJt5z49pIFB+mzxL0A0W5nJ
vIKwZTMzk/pn1M1AZmx07bgpj1WIL42wdkpadJG+gBTQhuSodBT4LbBEme5zhPdjmMx9uhOpZ2He
j/fTsgk3aFoEvpGC3EeO2a9xKpWca7O9UoQYU3dnhXSeop+NWuHIHkQRRt2VqK7sWvgUENMi9Ndj
Ikde/a22QIqIgDSOp7TFzy13Y1DntND2vxjLn8wJP9zk6WTWhUT+je5Z9QYjuKE56pRsGOAK8CSi
YXW7/bffi3lc239yQrjbcZci7jg9bRm0GtHI2ovF8fVVSbSBTIMfwNZdycIjtF5GWAVkNLJWBsd9
H8qb5+H9ek4woxLZXRNcCI4Jd1FdC+U90zhBmw9XouCgUDIyZUGbTZf8YSBgMgO59pHDA6QBZama
+IqOiE1568ZEY0Oz9BlmTvequZ5ff1Kej4sEmubJecD9kD/kM0+SV+BFUsYxjJAgwCupWgZdhTDg
tFPGdmPCUGZgLLnRAZDEdgZ/dM0LeK1z3sWR0aspA0ssEim1fbePOcoy3jp7MlG8ZiVU5G4q//fw
rzH8vgCSJcesBX4tNHNk1s9EeL3lTWW1680+FUc1KWdBxk+A+sBK2SQRcmTUyDT75A5W8MlQZwHV
rLW5kB7Kk6uSSN8bV5QnO/ilLPIShgRcYOpW8WQLACgOzyYaUTNaRPdzAQpph1vxk0HVYJjueNIs
Afs9LzCbfwWcvhSh9QNDIwWQNLh4HT5Ne8LbbRsQtE5zqsz6RUsSRAREH8fFLszWeqcoX8kN9RQc
mnMBjqGgxMo37s3hdrVNV4W2KzYMlLEAwy4hyScHd3bXigB0auuCFkd5ddfAA2zo1LtQ//su6yPo
y7ZcgrBWYlzrMI0zM5OhaRaQhYb4dcLF6+N68WJ6xiQoHSRVwSJW/fCuhkAa+romJ0MDPUYPiKig
dDjLAwKmxBxT7JXoI7aR1Tg3zP8PTsz7O/vUlrdrYpzfzEKZFvBm9sdgDM1GY2vP943MoG4u7R1q
XVLVjoTOmlgPllu6K8bHZBaxqVGCuvCGf2ZDUp7oumEMKNAl5aCgO2HpNzuwc79ofFjW9kyoyHXB
QtC8AVP2D6y9yjuIjVi3FJK4VziKlfzKJVOWWmmBIkeE5lmeHKDRVqRUhhMwDLBeveOp/ZBbRPJo
2xWwcyq3cGfb15TTi5rgs5gjRoUBN7NkJcM+e/u+oIhTz3jJjLR25aW/ZhGMvxm/HGNOw4dCkJa9
Q+hlspwIwL9HvV3j+CzKuIWodEKstHRDjqxUlbcn1fqdA1VzcmSJr2iuJ6x4KsuaFpO+ZN2vnWH/
xOEmk0IT+Twl3sY68aDMXUpOdUsAa4sUEIHhhenmPhqOQQucWHjEmx6XbnkWHAR/Hqlo4CzOYnH0
YAG/DUGOYLfOSgPkmgUJcUO8vG3/8ztwku8ZcXP5G8/0DBZXv9If4PXQ0UnH97NLZGKtCeFZ7hX8
be8Lw3yvbftVcujPNPddcQSo9Kair34OUNmytbR23Mw8Pnx83NgaL0OGGPxjJLNmZQjbzNE2qSlw
EUUWBiuQSV6BBEsg0eVh0wLq0HrHkiWqyu74Qs3cUYwPjS4mHflDUu75fU1HuZJfPexCtOJjtmTd
VeCfnH7StrzE2TzcJyFKGUB+87NFXtB6jPLUeAPHwlEcC1DR+tzoLR+vyWI4ceufw1th543AVwQ/
/suY2VWDrvzopuOAYr2kddfpgO7+XmPTewHUzrAOlmYlCJ5r3XEHUBMYo51nwo2iN0vIVN85WUwp
RnKHUYEhcbrfxjzKXvHFOqpPgHvJ2pnG2zbfWaWbDQtldEEqs9GOLaSjb4xH5dyjk+FI3UPdx2iD
fpXN3gaoDhYRV8Ii/C2isikqA60ELPAWBOQStUSs03dyPVphJO1I5KX+mU+4Cv2rgXhbdZlg9XA8
tbWwEiRnVjxI+NJomTn5D1LXLiMW690wrQY3mBGy3dNBlBR5/sDrCdNXQT+v40FaI6sYXNLcXf/C
a05tApD3gaQjyg0Bxr4CbatWtRymZX0hy4RT+uu7lYwl4A34NUgj+FN73iE7qy59qFLBzS08S/cW
QlsWHdKBflnClJf2ymo3suDcGBoa8AT66gRzuACChI93pKAAGggDiLOX085Z42Dp1rlsBxLyVFBd
rfnyRKUmSRQW001pGa2hfLpcEsc0QfOVe4L6PBRfSLeAnzvT8fcFFccj3p58Yr+IkDzw0JSt/iJh
6KQqpHEEu8DygOhuGmU+BB1ydboQb2IpwD3qGW8Zwwrefmab0YaX941BuzccF9HaDWfDC0smAbgo
1DHfP1+jsDNJ/k+Ea5CIx8/cJASjuzg3Rjxxv316mHlj5BC2kl5NIlQ/uXEyWKpr6KbryEOjs+nQ
jXV8nt+tkrlK4cvX7FkOHHZbVykEcT+dxrvKMQ4sLD59ASNMeGSFmAPX3Q/5QqUIkmipWgX4yiWg
GEbyZyonP47drIYVI6/2FvTdHTp7tU1ifiYnxHuF1PY+ZayJ5aCrhz/zpKDg4/tDQX6ZCEI0R3aP
lPGzbFwzfUaSGXY6zT94t5nmbbcQ7H/3fdGpWtOs6SOKib9lHdNzJsN9xMFfTe4eufea2PuXbnz4
QlWQg0R1MDL6PhiBJ4o0WJXLACxIJgei9WSYG9Li/fffJPyMCn32OCHGJrDR09Z1eQoBC1uoREyp
Py8I3gApTRMuhv9ZnfXtUU/y0ySnwLBq0TqsrQIXVJDJw6qaz49Gza46GW2V9hppSm6KnAXk8HNj
/UK8y4c+qmM4oOZ+0Sl+n6R7XNuvIK5Ee6chhW4e2mvDR9R7QcI2ru23AVL2QEI9MUhYqhKIe2hP
p+f9U43nTzxKsLuWr7nbANofSk8FmPbXYcDRUbJ2VB+CNP988CDiWXCtTLb4XDR7VNXKu+bdTSLS
sSEMlgil+Kj810v1OO8acc6b8zqTZOPYCkJyfQeEdWfASGuNF5HucCGeVAWXaYBF/ZJfE+mKaSRX
as6Sn+K0mxBLGbpDLt11gUeiQuqIYR8mk9ZYK43eVpnX3PgC7o3phkBbvVsv5l1oWlFJ6SyMAnMT
DN1jc0yPrOLOxI3JFvlzszsYasdGdM73xGwq6UOBhz0JzMyKl8a93cdSo8Mh/FehLbQ3Lvi+lHsC
/N8cAxdX4itJT0Ez0TYb+FRNkI8/0j7SUCb3TOce/K4V19hL/oIZr/Pxeyij+P/77ZE4451yfp3Z
4gvdKadhl+nezZFoWumHGaH8jxDyFh2DM5fkAJgCrOpiuhJiH7Kw8CSieqnkoQ/xpEwtViA6Y46F
ovtciX8bCkqc4vA1GaLMdDMwq7zPw3vtCqz7d65R0UIPByymgM+gzhLaRhyc+7K6tyVoRvq4zf53
drWDTTqeWx49Nm8OwbqUfAu90SI3J5CgSZxGjeVhB2zQmm4/0NYZZ/dbJ10MecYashhQbbxee9dY
Hb901sdourAPYW5vrHkGHRVFDbQ5un9ugj2mI3rLNau+vh8S5HBZD8YzHVsrMAcGYBt3jgTVQWyA
sMYZTm0JwpYa47+MJv93eqVNEJcAtWLMbW/3XuEC8NBElDNUPMWNxXmlBt1wJp8wmkYsyryp9Ept
0+j5cJfNeaPVVWSZ3+UKXn5nr6u1tqsPnBevO3SuLWYKmE/uZuxcjbpdy2rzQzXM1d6T1MzbTfRb
qvmP36ivqWkHIinM1TkobADYYtnFsBI+Nwfi2ducMPd7rZqTAtaYrOq/JIRn2gXIYK0lQ/MY11KN
dpfuAHtEQ+eeZfWEZYVNvpBBEXflrVPlN04bJE+0eUh6wiiUuell/4ApBWxaJh4e+yv4Xd+tmSjS
Wh3aC8nnrrWam/x3TBxDXH7Fb6DUkUogJIonBDkOyJq7UDPsP5WxAJ6LzjG8bfnsTZ+3fWJRnzDO
LCDkFeeI4E0EVZR2CXiw/kHgXkHbhxbCaFLRvVC9aEbKeeDHHgV33kzksK2ovy1Uxut+tBCWg8b7
GAeCq4jNM0yRWF7IjG9PJIAB3Koh3yz1/pH1CxR5kMsRtAjP4mQIrNaV3afnW3UsI3IHedVnwl7K
JAUfMtaHGtNscwtSWK8m7gqguvbQgYChe8n5pjEgNpV4Qu0UDKMcDEfYNsSJt5htOaK50i17hOI7
RGAvMXRyOc7RFPOZ07d1e5+IPny90tuYPA5MI+EN8dQQ2Hvg9vioCXoRuabXZptmtHtKYsFllf2o
Y7LfiOj7yzby5ZjlNHWtCr4bUEKDwnvLTP72WhbuzjCJoGprXovz1NrpseXTHpsgGnCxeGbUGcJe
8FbtfSoKz9ok1JUdTjoUhuyjPAxAgqNuX/wHAae3QnZsZKUi5IueiaOQXeBkeW7Wed/NIEOiq/Bp
Af4EDWsUCKNL7/RYEJg4HudqEyYPL72wYH1Cp597olPC6dy4C/zriJ/aCsFRqLbYzeWwIEoxL7DT
SUyX/JReuPiR32i4gjZMfFgM1ccGanLyhbAvVFFzV3Mq9p77wakZQrV5vnpzkvHEvVgXaq9XdByI
J3+q2fchzeGW6zgWP2D7y+/O6TrF7Q2UrITGwINpv/LEUCmY5PV254m7ALQ4fyU1y74fHBr//49V
fAXosTs9nu70magZcBcTCf3UVOWCc0bs+KO5ZPUnrBsI3AyMwhRoax7ytX49nUGAoL/ar3nLUPrQ
QDRPvYzcIgf/jR8AUG/x1pUz4D2obDiuiiQuMGS+ciOKXjP6GiTbQfghK0M2+wMk0BiySW1H5EP6
0ODYerx3x3bJC5hCdBgZkCxP/AdBAR6qFDAXu5Aqxtwnzdaz1R1HE/UaYcLFstj3Sj3tmBFXpr2T
0a6G3qPwmefPI5HthXQ1k9r37W8IRlh6SdxKPhR7cH65N9OkbsY++h0mh8co1cCYhVNB5kHC8vzk
6gTnVuvd/ATdlUgDAxLGB9zjc91p57BGbRb0638fEyt4u7EcDAxg0UNw8eclsdr+y4OBgWtHsFXE
/hvU6MIe+4z/IC9Cfd/k1nw+doHqN4/2c0VIFdqkZhIrOUTL+6Bw2vHev867gWeqdPgc6/RATPOB
YHGw7UJDwvJQ9HzP5FufqhLhRsg/n2gn02wcqVh1Nn3hXCY9nqqW0wzGtpNWdlBRaNMgulSoQCC0
wh89InIUAcq6UZPSAMo2xp+c+1i+9jpxvYVRY1XUDDe9CmFcz1tS9//zpJy6IYj8JbYX+hGVMtWh
JL5EKtDkyLvmaeHxT4P/kkZiT8gDEMeCJc4NBI9d9A9OcPqpD2NZf5IMWAqQUb8z8t07/I2sseOm
Gn7dGclXXEbmEymulKulD+709xsu+sJT7WHECnPpvblfPu1kj7KcQ/W/OVLY0g/0wbbC4yvSZ8x2
/EmvPfX8B+qvLXr3xjDmPbzqwyJrpbjBFi07+AvuImqRnMsT6vq88qcerpoDCDbOEElv3mgU3T2g
EFxJj7b1atsHFrGPXTe/jAnGNrbImc7U2VzmgWuMRz+Mq0eyiqLPQIllQ0txCfqQAAnWxLLu6/AR
VwJ6tsVKHoGEzcsJ7ZGdu/lYvKOcAZhKZWWifa//P5wmZii6B6FB4zxxSYEUDF1mqC1AG9UugI9R
Noy6hQogTIFVv29qeGaseUt1og7Bq7bd1sq03Ic//xg/yqZaHD9d7/BDfXdQCriOROx+PBaJEzY9
2tl+/2q1inXXFEFemqkBFgkSdo9+uXqEVUm+4zjnfTxavQKFTtb8IFbhIRC9U4FQIIABImeBBHz7
xpLCUgft2Bv7QyKqsxhJAAkqjwRcqnge4QhAOhY7hreV9moUI8LjvTzwXKbmRXFXRiiG5rc+g/aG
KH88xKpJgmU0jXCOj9bzI//wEGvIIIlWeqlti/NvP06FIv6VPndV4UK/xrKR7YzSRLUP+l0Wbr5a
qOW79+aurLezBnXhW24e1uXs6uTdkGDu/hP9+i/4gJfXDypGx3U49u4sJ4wV70+SXiXFdUGIrK1p
h+f1Z3X9wc1pPWTk1FNxXI8rODetJnxL1wtjALA2wFwPoRUCkSAs6inQ+2EG4RzAHk23E3HbWBWj
FXQ2bbEMRvbb+zXO7G3sADYbITvPtfLfjRtwsvYTZaltn8sgY5+zcn4rL2n+ukgn8PoC0C1D8SZQ
mgwgTtVBSdn9GAMvLWbzJcLcTYWqq0Qcor4Tr2Wr6Bdx69kwmri+q5bIPxg/iONdsvQ8D3/3N57d
N6bG6jzFxsh6nFt55PhP3gaWT9+bOierSc2/B7wDOa5uH9RqWpDJG8X4jhs1WaBkuE75wWptCj4Q
B3JE/4jVYxB3i/ugoDaCBT8w7LpnQ7XHqjfuUT6L+ZFQk/DkuOb+/p3jD6cTFRmiDZZNzyjehgho
KnnK8qfeP4uA5VNk+/Z+ITBniDFghyMlw17Do2QZDlToY092cGdHB0kyM0EM+DPW2iGJZBM1H6nL
8S/5B2SrjnFBFe+mYsQjftQ/XXg5ZNwrGcQX5KszaOf5xDNHXN8ZxaBjQF0uu2uyEU9QCHOpHwac
RKkK63RHNuzpyTYtPwoaX3J3tj+2N1/RLVhVv/QGqZzSNc9rCFUcx5JmyDUtw44TnimAG9gA25DB
LpO3rhXGiJR9H+2SK8wLGCPfx4bVdBx+Gf+CBwpBQKkSmcqNfbqWxwC8xNeKLCKDCPYhw/WHkkTV
k6p8QRvMNYttfZEjk8uf8YExmvmmqaYx2mlWtMPT8v4NvOSvcZ9t0WGEEJgMqo/6hSwXahWxy9Ot
XAzJdNG8qNK9WK+D5/oyfHd7edMgLBPQ/T+rIIk3ESwVQLw5gYulcYbmGFug9ZvbphmYHS4Qfne4
pm+/HbWQcfIBTK2UpDwyip86ibj5S6e8AeegOSTSknQ1LzmNn7b0Q9P+gVXVdoFgG9/qFhAnTCQZ
xLmBGJIsYYU4OkehD44NChsjjoI4CmHeVhWfqV8W5Azfb7nP4byMpWZFbWXLxC1MU7bWEEQicBLZ
20n0trPrnREIQfdWNZNYzmSCzmCAQbq+KSytWyJcmS3Pe0ppwSheM/Ad3dI6b7fSz6tKYj8qOgKt
Vx5HZzrPqgY3C8QwX0RmLmLtz+cjDHa6x80TerjsG5RunA4UUKWYhVtgo7WRuGKUdkKFz/HsKGGM
uxB/YUycUznx5+BwsxHkKMLRbjYZgX1X7SOcdP2+zI1P5PC6qCzFTe3OdlmPZOWBwSCTrjaiWMk2
hdT25ZCaRUhTWMqmRKrSdumdcDyjftv9OhImMZJZkNGH5zuk5SkcLONnLSUCWk+Tdu5DA/OqDTBL
GRAxhLQ4Eh7MvE96LbqronFu0w+LIaZzoiegKsjlUba7SJKxWdSqrcfBycvKYw1NsJ7OVEQ9Z6bu
Z1lUsvA9lFfjrJMj3x0TFU53aY3+PrPS48vbyPGRmlIGLLrGObSl19Oy2qgm5uAEyIuI1I1AA2b4
9JfL+UnL9JhUjms5PpjmPkrWqWy1dhwxRzIq6pZsCOLYOJy0NcdVUmGlAwNLcbsl8hTRr/hG7AD0
SWvSFVsQvdoGmiKTrLPmbi+uqh665/vh+RDZybRlJ3V5yrJhyswrCxeXu61Ta9mJftPQnj88p1d1
Sw8qIMLcvXzaNX7v8H12Yr4D7JCJCYRbH35tTIdb0OHuS7101zWiqVRBUiFxowLT2pmwSRl2zXzz
2DR6y+g8j5Q6S6ssJRoui1cWlsx1vjrA65lIwTxLNr6BkDMg+AmNHEyc8PrKiFpZr4cCkY4tugBD
M6IzxF0uxHftXKH5ggPeUAnsutzjWLYoIzqzU9EX7OJf6asKp1YQD8uIcXGuclIZenRzfFur9Lzn
WVInXQQqn6e2TGSf2/ftOSukhXHl3Jefa7vt8mY2f+fV5QFVbbBmgzQ2lWeE9vskU62X8pM5Dglb
F2ukGTP3H3MJrIKZn66GxI9x6bl6HsUzEcVvuwBv9kajubBUjrXc6QvVALl7u+M3DxQqsh1+78PS
Vfkt4mBp7aeuxBI7yR4J+rP7z+fU55jr+PaKn5yfkqmgCAW2kl+JBRbkTskrBaeA1q3Y6zXbNHAA
ZvEHqYjJ3Mh14ECqg/4iHzumij0NRAteglddrGbumfsjTFB9c1ejLDOQRORx3IWHQv1r3yTJnMx+
PUJaXCRzcMowZtqCBchPNCKEFULCYlL4j6mx5/UmovycazZxIWuakTUyDKTOTXVPHa1VNDHtPdqR
GZWaIS3WG+DK/rjaOlEw4AsFdcWlvXnAqgkCfC+tK8LCReLgObimdMYfVKf4s+zyZIftVv6ETYak
1Y9XvhTMttR98AvuQymYzfo35/HnL65hAhGxRwFleg9uRroFD7e1H4TFQS+oXu/f7X6fHu7sixtD
IgwHiwPAbhXAj2LTYL7FpTl3OKkK6igDlHLhXZRE7d4O9zJJ4D9/UWTVq5Fv3SGoSFPSUAEe0W/4
8mldJ8c83vCLgy/J7S9byJ4LaKtCGKiglkHHipuHg2T8wgU034fnlWZTmqksGU50MMjtzsHeNXPh
Q3ersiuyrdU5l2OPZQ4LYew6XisOByDgTocXjchgHa5O8djgMSwvFVfEoQ1jnv+xotP08xFa03UU
MTA0c3FAe5PfJakUfAILxy1OKdtrD/tfuQfI7S2G8F78pV3IIZcz7Tg6At7sCIBNbr2UREs/UI4K
VP8H+2ZoaeqTIGIvl0BZyanM7c93hLp4po/OBjPTuCRvXsEkF0XOJCJw1IjcK1VDQWS7d20XLgSO
hdsx1IhPvrgXTFZE7jlv3Njr8kpBZEqYf75c70YtFeaFKylvFMg8k+xSa3X7zk4vfdu9nC+GHEMM
7FYwyYHo3zGcOWd+4L2YblqhMLVZdWbWgOukCqi3OXi8VlV+f75mEmWrxmAc48/G2AG0T8AmM5g1
cyBf2xVoDQHUidjhi97xppqbm7ztm3uhzkphTOh/hLHmsu04rqSsYvsIFzgBkiFqTQ5L2rQc5Sla
2qTZUbqCwMOyj8pZcGefYMtxP+hW7Ll8vEIrt3y4zgVy1Du9q41Qep2EDekBEVnySm9J0gwRTXsl
eGFz0RRRqd5zdsN+rOIbz2Ud8g3cTyrKpAG3BcGT8lIXyKS+jjysw7WKqLAv8fFXbnlI7BsXTtS8
Ij3RVJ/X8iVoyewLDLqQqvTrK2fEP8Cy13JBTz+Mmujz6JZh44iLZ1MxaufiYsu9FKuJ5UTmrMcA
T+GblXwIFA6tR4Q3FRZPrMqAcDNi04AD5RayNdoHXVbCi7D+Z2sfjQLaFocnJc9vVWlp4uiaHLqs
QTozYkjzef2pB6Nz2aWHGmqcSTHCbfmP9IvfY2X6EWgm33fTubreHkAlPE/ceuXeMSCQuMkbpsXG
OWF7yW4o2haP+lHYPkkOrM7eaGKHoSwE35lfRCLzLGGWUuFiXfYdLItDKBiIMelPbyFnB3eSxA2H
XaPFOpjfX7lvaWji64N86pqf23FvWY9ys2ACr1Q1hOH3RKwCPTKZz6lQaM4oMD65gwe4Wwi5IkOk
olC7dLJ9ijn4TrYK9AFEN2bWUEl86GQ4R6ayy2OGXwpHZJPUROo/9JKl8GPauzfT3hfSn1KfDaAT
dhEqK62VElSf6ad2IAqJOnG+p/7bAZr8r9ky5JKzKonVD9Bu5KEE1e1aDm1sJwAI/KztjSqlIbkL
qmXqjUrGAvQxc/s3rAsnpM977T+RLX5iDb/vuc6jjNlj8GF0rQBFuzjz+OAtdWKS80E2I+gbneUS
ZenOdBL6RYVa1nguYIAFJxnApt62FJBNVftYcDAwUIGW0XhB/2h8cSiUoFIjXw+3D1/o5LNL5CEr
aZofhMocpEOIeLv44S4orql3zbyAq8kVtgSSDTQPebYGJBS+C7kSnM8pDZ6RNln9QNnY1CMtyVA2
EfwLIgOGFDapRAS4ei2Dcu9UsgC6I1bdoKdwEHzBwZmcvxRzV9OmJKZr/dtiVGQr7c7ZYJ+6CecQ
+60ZSh8DwXyUl4SCXCyNgNfvM8kAKBCC+y1ED+aVZ+jShsX2P0H+iOoDz0PbTynIWcy92dQjvII4
vp7jvoZPkUH+M3fuiL8kb0ndLRDa3ARwp3oHx7oIdKCFa6AoMyUN4xLXZACbt18JlwuM+hsw7WWU
/TItfwNIJcUgeaVIp8c7+QTEbIkiNevm0iQBvcKc2sI376bi2vWAQQTaHLz38byypNdjFOPz0Y2r
2OzNsFQbe/qEf8aKiyEZbxWgIYDoeeHyfaCFKcXsey2YD3a7lNVfoGYW/o1PFUgFL8dVklm328JG
eLTVV0ReISNMeW8lEXA7GGOnrBd7I3rbPbhblGHw5gQRhAQMV+ihKV+Y1IHfkvytQIR2AtSMBAZF
shosgds4zxmOCM96CraUqdsE31K9emvXu2uAHQk487oxdbboEHWuShDXpO8q4bzE+UZLBnRtdJ8A
PvVrdITyRfoY4vTzExS0ce3PWa802e4BryDa4OcMrjjzhs79S2s91ZIsoW/8zMx+gUCNwLQk6Kqw
M7f8kwLyJHqDuvaRKods0cN7zhUQZYZanjAC2onSJCYEur3jmQyh8Hz+32gU/p63wkBn9FH0nH5N
G5jFzSuk9ioq1bsJXuoNnqXsYM+kZgfUmNtoLfutddoSrXb86m5Uxbqp4NSdCqOBHh/Ien9ZNJCS
Okpl29BOYsxHvfRfMUbqQZ28SNgwzN56ojzDM1NJqKnNT+vZ43vkKP/TudPwZyucNvTRs51p8vqz
3cFeIcbYHf7Gmwr6pwMj0OJV0ABFs6/6FWz1gr1omkDEsZMWUCD1F4d1bQKxiPmf0KyhvQMmBVmh
BinnSZb/v1lAVtVCuh5EWPeF08Cm/Pl/qDG9+HwzS5LYkWQGsgyYMAZ8Tf/2qaiTOHFqbWZc4eaH
1SQ9SIY78YZxnhne+2IW45KD9M/ryVTe91I+ks6KFLSwWaSlCMr0h6MAwjg57Cgmv+5Lsvyv0N8V
IP4anDq96DB/4dpz3CMiboJJrdkysvnCc25NIGR/Wu5lCQ5IKEeFeXroIK2Jxfa/OYXQ8vcZrfzx
697e0TwTkKLDVUgYqRrqUU1tLxVg9gZ+ekuq0rmBcMTIa1+ZJ6OD0Q/9c+VICzF2z+UllI1yizxy
bxw4Gfa+2nRfjY0SYfLSkOBbQVS4VPpKF1zcRinWM6xKaJ9k5aY77QeMWOY976Z1z90EIf0NrCUa
qBUpq4f17p8bwtmtAYAQJxP16qrdAxqgsnxJ57u76vVis2AbVZ9IzeLlnLcyueP6zIwL9AUMEwfB
O3vYM9PR0hNUZdPpVW/LFFPGGNwctpBfOtSaYu0VCkcLa7gU/PQMKfmPXn149LqV6yYD9jIXMVy1
2Opt9eyoposhzRf9opVyMI5Em0gXkR4LwYfwor/lIh6rTcBz2hDQ8w7vo2LIjPsTdRnjg3JTJHIu
w7rAz51nolgKfv8JwPk/9T3dmZWgv6l2wcGdoZBHfiNK7UlcpuFVips2HaeKq15YDCTvix7aBwt7
6yis1vKPzOWZWKBtwzp7WWPLxZmeKN/NE70BPki64HJL54iXiXm8drNb9uFRjeVdZJw+EwkTa6Bb
RFjIhQGfK4aBg/0btFxZq0heytJIaBZO5yhk9ju8Fv4w66Gk7rimgiaiI6pQ0Kds02QnsblEu7wm
INPuIiQ+2tYHVXnRCy+cZSUDCrUonoPmba88g8mRnrIWOICM3QPNYxRkB9rTkZ5AIoPnihHl7Rj7
9GnyeweOzRXkgT3ZHOCXhgTSEjPlMqY3HkrgsszIWP8PR2i1KKNUrrLRo0JLHXyVk8/7nhhNKDkl
buTyAUJoPQUQlOeHxcOIJM7GAmJ1x1YjGE8mu4czaRAbHESTBs/bDuOBwMVyJ0QGqgOEo4GeadYg
IeKLoEEt+PSYp5fmkjQJVfPm6JbR57wv4E/YuctTydhfZbbXAU6uRKjnPujAFUMEHHMhag6cxCH9
tgAMo7tsubj5thmSf+UlZ5Szyez3Ag3sycbrYJDTvGTHFkrQuXOeynVg4SK/bU/HE0A40eFlj4ei
8o11c5NEWBlANKDnmbXi0hOrCXzNWwZ1bJbeCC6TK9o1v6vO7AgF1XT6ihihVdLWsLP0F+6D83b/
40IyNtWkukGqnecZc6j4SmxzZkS/gcgcO6vMaroCBkF/h0D4QZzq+LIovtpP52ZHMeDA0yLV8EFp
zF+g8Xz+1O7yyhsjLcZ8ByKKjiAAHRfDhkoOVrJ8MiBX3YopLUSnoa3qwQDqO2dvNK6sNNv075N2
/YvhvNjV0TENyQw05uL2KGWxoh27qB+QP90ZnpfopeDyr3VJ2r3S6m+WMwx4aT4pR0aJY2zFZ0kA
gkviNli/zJkunsTEgTRoIRRPutgZ3ovHgM+OA1kpgnF+8OayxSwDbfpkx6y3iBP3p/nTTqG1vYJj
RsUrb8Qv+g4C8xe6+CltCWqZubuqgHK+Hi6FvfbVNgxiHllOhifN09IOQCuo7W23A0PAQFR3iQWn
0TkJHDEFcr5MPWRxskF9l0tlduWVDsRXIP2KXIABnB4shvS7OrAdskZ0+SypGcnZsQAOcy5sXuzi
wSmZwg8R8e5meEF+E5stHuhD3bRaJJT9PJoURZumHBefAKu+jIzOgADC2hEnZB+WTFI5A78KaYhg
7+iX+/gxiFtmenN4RuZ6q/193jeJ9bWoeF3Qi12J0deA9GjcJ0Mv1l6BEXtOf0h5a5FJi0AOu+pM
KcJLuHD+tuP9OIG35NNN+0apriJrU6ykqXuRgamJ8GirpPXME6LoxfiM/XHMsq5A//sq95Lwa7DN
NtSduSvVIbVEnJ1iUu7rO6FfAWdbMaGCq7LdkJsU+7MYMBqR6K6rtCK9cPXTByQxZmN9i+PIlk1F
nS/EzdE9PoVExpNC5yGRIOIjhEcAm1jLne7kTXNuWo+Yx02X1KEj3AbDz/SVUETzUH6uzeQpUCe4
qKUllNjrgJfkgpI9NTRYWHWBlxM5Zu+knz3PlsL+9LypZPSLBptVk7qpj9rkee43wLEk0RxFKC+n
G4xe7Z3dhzCP2wcTLwP8CahOVlQSiYln/YiWOMVINF0g34xUg3YChWpcbEUv8HiCd0kz7VxaDVXk
8sVWbg3y9DcR1AKBU5Ytkctjotrvzt1VLghxEeK4RyDqBl+aRGyEpqPqiiHA4oOOnT4bW8psqarA
G7wh/cayMWxwiYAF6Zj5z+uD/odLR5mHdyBducbJAjKUqv1GTWYvKle0o+0rsLVV1FX/uYN+IKF3
W2kb6XKHR6gmREjqEArft2ED0SK2mH1ElecDPZTJ5YQ8QZgjE0P7Di8JcBG589mKK3sqBdHxitDQ
o2W594mG8EsxQbsNqvqTf86jVAzahnm0S4bTE5kWf75wz5mCGQ46LgtyBinlfXQhkOn5STqjt5zn
lL+4OC0ewsCYGgnClh4B3dwxo7m2Ulmo5fsJJvcuF7zOj6LJBwyqqT0jCnXXQ+onmONtO3p8DXht
GERAGFKQ1eXQLyRxapFY9fK6mD4d41WpJ8ModhxJw8YiDD9U3c+yaxHh8xUkP14QLAdMeGcQw04Q
H9xbSVSt4oKnLnMLLj98AtnYtYL0mwr1MHffe1RtRdIJo7PV/t7TfIh7SnVgpLGJ6vdfv833Ex8k
hVyCCxv+oQQ1hpPa8zob5KHqVWHpq0Gt1ZOUng8rLFgA85fRIZWLebHFdQ2jCJjniT2nAoCRfBM8
48EnML17Cu0ug7RjlPByLnLEiD5Yhqk371+NA1A37FKeYraaMUEleVs2nePDCjr0BEkhSMze2WWE
iMTaVdGBZzFSxJbQ3bY02QkbTJRdSUti40teGiXq+3UE0qwIi0q5Enw0CIlo4ollk4WCyWyM7Cc2
7aAjQ0zh1pEox21L+rW8l/Pa3ZUe9iQZAbBpg5Yu3/WfLR415MqysCdgIZbSSxS6LL6OWXfo33zI
tYVnj+QN79bkdpFfQU8hIJKMwTyADZmhsAqstmcgwD1K8v7gYqkXESE41X2iREppeLnZJv7wy38K
v0Q2ORTXBvMeRiPiPfZZ43pqrczxIsRqCAr+ejSeINiJgByKFhxR8oSq03O05vDyDvullHIclLMg
ge8mS88nYIMh+XZxpnPP2FA28RZOEhHqQKh8KwnMyWcPGL24WLhlzz4k+WE1P5THdKt5aw3HDoLr
d154WxqPa1zr5wmiqRxSi//pBJwswMdX1TWSH/AGCqUPlUgb4p0/HtOi7/cMZY3tNGCbcYmkR5oB
AmBeg7EQ1doJuSWSG1wxV/PophMXKYt1DucL/cVHBXPNSLAonFA4PyfMu9QoBR1w83OS6chrRU/6
zlKULEXUw0sxWkbcRTFay2fZd0Pmyfy1yE9APp3RRg+flTkB6gSRlnhluWBN585rfYtRuDDUOfA/
aR45JAPSedzTJbmf4Q0gkObQ7bD5pkONMSqcz2jOKfEuK66RE9Ol23LTKxhQTuIi/lVgN2n3Z8B2
nSp4mTIeL31EBI47MmFuojVhTdQBIHpiAuXKsdGQ3uRMSga7cRjrHE3fC/vv/R0PG5p0urqkX7dD
vVl7XgEDesGIcJ3k+a4hMP1x4ZDsbmFJUK00KdRVeL+HZG+qRPwo6qGj6b0jVx5yUCgavlMz7nca
RbczCCoUnoQIltME1FS23rjIvnkd8Wufe0tupyYYsfsCszzQ31jJWUT+i0gUH40gDIRgKb/UFV3p
Va1sGL6pPjEpLZ9fgoO3B1LDSMJqP0ylP3m6nY/TBI5SatSJ78akwyi1VcJYhvpMNgQiW/QLJrJO
v4wS26jHvYsve9QrWwVkbwlXLfhiMMwb4l96Xrb5LWMxujS7DaPKLJNasaW6dVbkqqSCJPSaBh99
zKLrU3BhWedbqG9iHGX14yZBvvzFW6JiNpLMl83LiZn87YEw5Yk9iGMZJlsm6cCn0c+wtawsHKzo
bwO/WmWHpzhna/qqC5JVX9Z5HpSjRf87jTYq+k1Z/hZrxuIP/rNlGrLUOFtpcibKB8LurN2UNaWn
/4sjLIiLHeewQr7Cvm4AGzeGMDinyiDeDTtUPRtIV4NH//h9IgBzM+iqf0b38SlBJfrVJxwiRbzU
//32prJ7zMRVEPJIWgSH3EoSibFlmOlHUWFhVbnKw4Df3TFUYxG9bRYGkb6vQD9Nypw1UwHGMbi5
/RXWipjhnyrkduo7rQ/3qUClM7WPmWv2EpvLb4xVvtl3jdvI+zWxUxn1d9kQB2R/A+z3Hpz3PC7S
7GxXbwuTjQ+CCHTBio90D79G1myxipClN8Qbi+p0bdmqDfAQaPMPDkRMbkW3qBMNUecOCUtwEV20
uLeHYxRo+u0BTnjeKrT6pegB2ysBR1K5Scr3ZA8fDlLwGzjWxV7g6CNH1AGvd0CsJN4+7nUYz0MX
llPBM5P6iI61j2tRAB5oJEFVHfM41W1KHP1YnKgyVT9yFUAh/5FLs5suIPY/bQhZtOL3UZ/bGQAv
a272VAXCTVfT6ccO54meb4fIRXXFqlDdmIo7UAfbsualiHCEiULtmlr0gT07+LzWdpaFcsMn3tDg
BMmdBwns0RSYY6yzDj8XuYkpmyuS+/V0G58k32D8VeuI6tTE2RSlzRXE41zF5TM+KNBBAQDgUQTA
vpKjRDFA0DT3w43po825IDsJfjL4Aa6vPO6t0JSQt9lrUo8D8ptP8Ob6CVItbddPakvRjDSasTno
mMepkz0oFUF01ruqp6zKFCVhmwXc6qN406IvCi95FgpQRYpFa/imFemQQU7tUzvdcrhNKWtyAC9Q
TPmgHJhvu5VcCa14jwmnxOuH4MTKsqa/6XYiuw1wHlnTr8Kst7q7SfaFLDA/2wY8kCVOqvb+2Hft
a6jYpvTTgHmjaXbBXGlfvwSSKItdlzX1N0mci/r2pgF5Ux1UTDoVLS8K70j5A6e++Xp2ltqLKBb9
1yDaDx1ZST7L6xWV1ixaX7yShbn9XcT1PbHFteJxrNhQAzJmICgfewbqCnqu2AaWqwJuwaQILC4k
+8dkH8r/vwnDcc5oER84k0Jh7WUjNvSilOIHVFhfa63qzKnHsCvRP4yFW9MMpOd7ai3M2Im/aO9l
KkluAxWWFPxYBDPqJd48K8Oe2MixzIJL8hqNxRAiKEJCw8GitA7Pw/u7wOezToDk+7eJ96LkFxKl
EFxzaUu72coQRTMrl2bsN4k05BJNzHBxb3FB0CCarixpFwP676gL7TXobF8hNVzgeAyKc16qkrMx
+xwOmRAOjETn3SjsR/TiB/n/R1F/JM1Pvb36SdjgG9l6DUQZy1A+nFLVe6LfUsqhEKN76EdAqTzr
Q27RHTPJISm89TpboZu5bE6XIVnyH9TCIMTuMfIpqIo9E+k7WOywaEx5itr9ANZW0Wpxi4T+JF3R
Tp1yhDFJAwVCMXf1CbO/N1AvvruwnXASj/Zs0eckyindzx4460K62e+ADbdjC/W7olGP88tVTaAK
ewVA7pMnKdghnZaS1/rHM2TIjyGieSbEXGfCCdLQ8jaAwzpqo0o1TRA3brZPmQKo1o76ZQ7OCKbr
MozeKrCvuw9O+j1fy1vND71PihoRpfLuOKbD4pYt31wlfPijsjkL8Wkn/DqtgJZUjrcxBFBNg+tq
nFTMVSHUD9KQd+eLHFovnG0fr4BwnYI2bnfrv8bNjgxJtvl6oVnO5ZeH4N02XJLki82OzWhEs1Gi
nj31o2ykER68mF6QTLmO8pyjNjQRG7c7b+oa04jYlUk3cabBP4B3b3LdUHEOwpecQ41V8OQ3t7+J
ipxllaCsVGIXCJEUj2q9EnCgxYGy/DqvWlScRH+F86oqa0Frcdx12vJG8x9Sxi8ooLMhssDgBUfp
odJMaqQqHs/svaMw6VdsQJaGf5vqb1xJaUxGvxgNNiP9e9lJv3p/jFw9CWOyLFMFi9sfRSQDZNO4
dJnYm4UVRWi8tXANknJzygf1nHP3gqqHkaqs/Ehg1eSj5r/HaZHqwx7pRxXGIOXpU3ZIMRHVg1gt
/a3FEZYIOiHer7THQkl8kEKpZG+xMW3K0TnN6eD3zmoOmrNZ5wLwTLN0/hHPBEOwgcbqclboumst
I/ZzSSF1akiit2W6u7Kv5+ixlcjbM5300JadOIHYk0tk+WVrmlEgRGCXgUZVgfKaN0vTdYnEJVZR
iUvsLp7HTiR7kuFEbZYX7byIgfBPIsqbaBHXUdoRIX94VYPxZPr6Qf28Vb4evxVoqxPIeKuFawE5
tr0TvyGW1mFfmy72hkHn23H7eeCQN//vspH+GWzlDWkzneCZhJ3CRmOa8KpDfGiDrdcwwo/gNBSq
1MmaW7ZWZ8IdIuGkJsifAIPmVBcbyYFnZMGHMjNgbOHmxvtUtWtd8lpCvYG2Z4zBlPZeE/mRDpE+
jQvrfVRc00ttOKCJalkyEdRXd/UOe8c608GZXM0oa4v/vLlex4vu62bQikpNRcV4Q32+inwqOZ7I
6jen+pIU8VDUGaXiY9N77PTC2zlI5zaJKBSESQ3XBBroxVx9exuWNZxib4bzbMwySruW1iCglO7U
H8EZmV2IuMp342Xrw7IzlcD866u0n6ShXQAzBlGJBR6FmsPr0M11+g00YFTFlqy8EVgk6llM/J/q
fUx8ALNLkUmn7rYWbccKY4lBPQ006G1+K2RlFYVzlxgLYAlhlg0CZhzCbhiTsnh1D6Y8lUp9J7Me
JqYGH3w3LLnPDmR2kZrm6Yj1jl+Puh5oKZXJmo8fzx8aB7SM41UaxQHf88dqbjOZ4hH7IutS7D1M
awI2Y/IuLgOGNW0tzlQjpuBdprC6Yaal7WPlI8H11Ztw34yOq0Z6Jqr8YU7qnkCB4hfhgWyhCvVL
w156jww/meJTHlHIzY/rSMxlSEM4aFARjkY8H+JnvGe4vNOr/5SVidMi1M1yWsD0zGQplsD3aqZ4
2KfsypJJN6H5idMA8wV6VDRgrM31nAEZVpT3/Op7gXJwQUsNBztfkBEinwp9M4JU//gyXHn2CgJO
yUDQynNrTbtbO7DqXseBx4cAXueOmwiXNEPJY4DWJsqWffo7NpkA1DIHOYHgCgCUN63lOSp8aJp2
HXCrBOr4MeQXDDwjPrkmVT/Vpw04byAJXfPPDq/q52N89LTm9Qca6X8DXLHs3NHMLpeNRkbWNZp1
cfH0cRkHTZzmNAznLpikCl8psZMajBxB2+u3pjd1Lb2Jt6YZW7AX8YMjv5EjjycodFCA0liT/uMf
4cVMD8vVO+LPPG2sG0qcGzY053SXtKKKwsxttZDoVoWE3u5BIyg5Y4M0BCbMhkMkZZNix+1t+56R
xfBB1qoaLV3VNG3u+CGUJXIDdVEDSAxvofb/96TjIOjgGNimt1x5pILY227MOpExCnUcdOGX3CKu
KAYy4Dv2En8vZ96P/d8du/7+/ZAIMpdCzT4SnSZweMPN97EbI5NA+gcGby8IRd6UaIuRXefm3NQS
XgXB6eled0D35PU7Ta52GOTMao/KBYn6ML2mt5IVRB+sZXsEvEJKjFyVDat8i/QA0cb/JbyEeCzd
5o4k5cvGSpnDwHU2Wcls+pa5Y0sbAn4olxH3niSjLQZHoVFCz4jFQkof70x1WX6kN7kRBXqG/BPj
tcEbO82h2WD2ba3DgSObU53UCFeMLQi7qBTPzmnz0o/IZKoGLhgYTVUs4zK4v5IRM8PYa/9ntrZI
mMy7EDss3hTFiHDHUrDnIUYWkgicjEhxxcBaOleZHUe2xNEss9NB/IVy+QJyM4Ak8ZoYu9yxEtkX
GPRLuAfzdZ15afiLgIYjdoVoJ82Qk4G/ANaM+1hN6HntGvJTOFcvdgLSvmr87EtoBn0ZXsTpdj2/
1o3QwlBGPJrRI/ipbe0vmABaj5seJGTIwWmIb0ScivDImmdRUJAee7zGh5WnniP/oj7kTRfPyD/f
j+QLMIZPOXeX0RHuvxQcYYiHzKjm95odhKNyy4euAx+zy6Venbhbu3lwGpRpOzgIeSc7cavIccCI
MZx9mFZXDavfY/mTOq3oNO4iF/sUdo1zTSmNbRJAOlnyS3acmklgN5ZP2JL5fIQnqmp+05kKISuC
3aiL1m+WGfU9sVYygtMiaacRIIUmhaI2Y7Vr37t9mawELH2SWLLH6kPjTQeb9Hi0lzo7R7gghP1k
UATkRYkZAX+kqKOrLPjKTVl707ElKfr+naHtCAfLRFmEbPe8g5B4WqAnb1D5dpr2PbDAPrzRzmPa
D6FhHFaFrLoTyLFDPC9ckeS3p21jCU51bvROOAxRAHE76zj2/lzjEl+NMJGYfyNlKaPspt+3h9uY
XGCgTm7caoyVbOnozYnkXvi+tlorMTWgcp4+dZxzwjN8a6xEqXFwLVFFAVsbJVTAbFBRfG7F2bt9
TNuNKqE4g84CJTbGg4HtjBw+Yiwt73u2M10bIoZCWvQSVP/mlqJUIlQtP/7KhcjO491s11GYyNDx
OUOfNOx+PIN9F3FTi22V8lwpGjpiBOY0KSEuB//su2vVfvm/dH3GvTr15wbuabD7hU9sJORZ+Xau
NnVbM8BbHwgKifNH8yGsYzWkuG+MZuZUe5MG69crXvRThVm7a1Ct8T7o7TQ4xfsI7ts2kmEJciA+
vah7Lw6dynTVZoiHRO6Iko+xqLPdpupcBF+pkZz6fYGHizyFAIwlaBYY+1/zFgfSkpnGgPJMi27x
1yoNCg9V5IZH+DJxIY8IokrZhnUEOjSDBYgP9iwkT3eTvyb5FWjjWqx5fvhjw7J5gRs0P95y3hMj
AS0+W1eZm+yIsMr3bN1na35m8rkSfNqdbqCKhQMLbUrr22bs3kgF7BJBnMQJg12ucmMjJwF52m2O
9VMwqzHfcw4jQ4kj12aV1nN2nme59jyD0aWohY3k5bllRa0ms1yb0hMAnux5MqoTn3oezOpdI6Ek
/pwEBw1Tu69j3bhu5LiEKqKyfn9wigdjqNHrRKwZFY6uY45D6+fCxxRcg7HdEsGXjM43tDe04bli
/uwvwMAKhmUbVRu3Ls1GI8rgd4W9mP48z64pnwUpUyxkkh8cHGQhmHKi8IymB2eFd3sk6E5/1Yo3
Pf2LK0vx2t0cp7grpRX4Pf9JiM16tsW+Lj65FkiZykzd9oeEiLtTNXC3YftuDgHbgHgsBbUbbM+Z
hh+y8ISN0LA6Q+w1VK14Jbkywlu5ESO/635yWdtVYi2ZzVpjBTRc9ECiLneSasTHdY84FR8B4uHZ
P9NHDRyUyaHdQREPYTkVTK3DY50P74tZBCuIISgx2Q10KJhM3koivL/he09NdjPMFGLLhAqVi2Oz
9c/5fkZ+CbhJGhvVmXCj8ayAhibCszRSShFgE3+oIltBnGDoSal1Zd7j7uzQRrgLF9D/eAhH286A
rZNn5L/TEfQEib/6CqC60WnpxJgu/XY26eCVDfOW9HxUZQgDKbOXtq9eYGKUmHKzHxBbGUHC9nyf
BP5BNhSwD3FkYvB+R+ADBxWGrHdH9nH+HLD3HawIJLYJHAExzwZ64LEJWwYcFT0H8fngar1z+vDX
YHeAm82mJCqkazQtLOtVQmP7FRf2wRx1YnQGN7DkFGQ+d6NAsTtoMeK0s8YYOAOPYBQz6w4Evh5x
JBQhV9HmTHfIyq/WPu4d4LijH9a7qxd6EmxcjjoIw56suTys5199EUfGE7HPt/E71AipMseDr1ru
QeDHzuKuM6RC1mRtbSxnmNLsnMANO2oaMujedk+x1bZvVMN7/5iUkNfUX/ulB29CGPQncN3i+XuE
r3siwB6RCkzv13+uYX+vTgPlFwVyeylom9a+DPVxiSF0JsDpqtePRokkBXZzvtWx31982h5EweOx
NAvAQM/XhqH8jKdBrfOeOCtkij4TpcxABll818YOcODGzyXhLGFeiApG7aX1b/NLISfRq0g5GnzX
Ba2Ekn7nDsdYu+/Rq6fJ0Lrs91yJpcJyqFSJJOQ02mIFkCteXZb4Lendza1h/8+pSG1gqmzTIuKk
c8egdW51/ws+tBBAd3xJQ+jOIDAt5MnogL/mX04Ow9EzoWpkPLIwKS26kbhJvGES4hVm1lwM+3Y0
dODyVdJtWdH/MwJPM5gd3dIjTAlKYDkOqyza4OlnqMVWtRxcTCrK7ui5ZRzBU/TqMtGyi0srcySS
a2KmdhaxZjtNNfWMuHt1CCPKv4DNnMZKbFaY+V4OyGQOuJSoo3w8VrkOtB3he9AwNN7hs0Dcx75s
upa2vYBlNpYfexMPpfeW8FVd5I3To64y0DlCe7G9wUhOX4qLn+KSdyZKJdGyQVCxXfuoKnGjvs0h
G1yN50HGf/7lS68ex8qfo39dIc7iLA7l2zS4BN65ezj2o/0tazfTu10XBZ1jQ7zT5m2sv59zAxim
9keiQ9NxkfC7z8GkbMv6ACCFWnioeq2l4uO60oBXQCOuYwNHS608Q5L7xOBF1jJrPj4cA0jinAl/
+tJs4SrGEa2HnczedeMdTQHcUlABmTZ+R2MfaKhFRQz2o+tYjVGVPLCkseO8eOA7dD6SPeuAUjVu
Bi+1+UPWaqlFFeJqXv5tta7P9pdYkaIyNct6VmxIMBxftFrXRgL3EsjsfpT/qoe6gRD5pV4RzfnO
OlWS6Aafjgf/w+o/fpgtTFcogs3VoPZ31+C6fCaS6GzqMelC03fIl8oHsbSpslg0whGSkPnqWxd1
Hkikwqmw1GcLqpV93coXHTS8OAJza+Sl48TikhrDaTPXL6d9izs4V8w2DIbr6VldBkWxZPyZWT3m
uKH7e1gW+0JT5yYsZ9cOd03c0RkD0kX5S3h45SuCWJ/PlSXMthuuTffNCWw0Ee4E9MMvEI1tmNkD
mTi8OIKChABRKZgz/EzCRtVT06w1d5i4llei0fsFN+GJgjekEaZQ4f6Y7Bj2INDET/NZVz8PBMvs
uwkPwlChoMMLvuknaPHouMHAH4dP5EWUreXSeqCZyEkehpCs2Lutjb7xfYuAVOmd68E1rGQm8JdZ
oYxaAJWYbA82PRX7NZLFdQxoVWqI7kjFF85RnUM0XT/tyloWZKgZpXQLEMY4/8StN8Vbs04Lio70
8NJZqY4FHiJYZxQFNFvjgisU8HO24UY1W1iXSng/ldeepuGeyAHqqXdxyGfQPsUzizjFmTDNW/8Q
MjEorNFE7Kdj9mBdHm8r/+QUdJeDuELcRCUSGGeHHnr4SwPmLrA4OL21DyCYDSYy5I3OQC4isov6
exJzuHnvj5oFptRUFsSuOriZWYPxUPi2Sya7CZcB5i5hyss3E3zTsfrD6aeVJklL7ND+F5HlR7Px
o+lxNBAjWN/W1kE0PAyRhteEKrtydvs+XsNgu1mn5SKEqls3hdztyXSpoIzhCzeEYenfIenKAQFG
HF5WZAKUOdiHy9xqlbBcXVsqsdoUtX+sxGQJbbOWluOrsvTCLj6Ms1A/kcKb3VRVUtguzdcQXS/P
JjClEiskvJYF2Azg8K9Fs/cErwpQzrksBI5xhlbNxF8MUZnZeFeATTWL41BhqRYs/ewax6wlDvOG
68WuVGjWVgA5YMGhAM7iu3t5RGkaoePTckHTF/r1JD56GoIVLZu+8QMzwcw112LjM5A1QFQpKv/C
t99QuaYkB3loRTUfR8hQ76xKdXN9pjC4Xu7DR35TRsbSoPOpS3fwrvrRySYMKD6Hn3fP9T6/F3e5
aOv89jWGm8mUw/TIRrvz6DzDDHcYXFag/G4a1C4jL6v+EPWX9+Dv6wU35r8OijH3Vz0N75obcK5T
UT8Vvbt0dkpls5fWjsG0YPXpjohqynKKX0C5CphpSXSstRPt8Gbllh33Z0u4NtGaD7VWiHezLpMX
fsqaG+LgE89RaCrqZC3gey6ZGoz196HcrZImjh/XbszoY+mGn4uAYgK9QLsBWNpsKE/hYeq2ESR4
kMZv4tnvaiPYzhdOxXS3/LOOEDI5sJ/txv/4i6tKKjV9azPkWej3DdxRjWbPslCEkNQ4+5BjGsGP
UK4of1zEGvQFrtgcEAeK+c6Ddwh35lT3JmmtuJwc5wwKR6/6tiQO6JoPcebMRoDuYbcVdhMJIKzn
X/OhUderbECEqFDqDrXSFOfd1s5l47kXzhDsbPv7S1+CIbSORkVKY4lmBK6c+F0DRCD9BWi4gxvQ
ArMGF2WnUYPfUUryRWHtqg0dTk8SY/dV16hgAxl7Rd0bT5Rrog+b9x/USDFk0wOr/smniJIULsff
Cg/x8wwhxi0Ay+i/QWR643g5hs7dMex0VMKyvQDnWE6WxuDCyTD77oEwAatBVkvR/xfX6o/ZYlfj
Qs9F/eI+dpWb8XXje045L5Ks+ZathSHKFvlXEDoF067jgLj6qNBgkewZ9MgFnpDm0LzcZv+o7WRk
Ghxe9iQy5ukKSesMv65zBRA5xYuSpk9cAQrKE58VJwuLwKVOlW43/eGrjv8IC1yPrItt5hmGnhnL
lHpSPQXDlEIEN/1CYmnitrivjXxt26M3G/FxKxZMpj5BqpzoiVEGhm6ttp0wKpa1CQ1GsK3iqaP5
a3enP5vQ8ag9mmzoznvadR5j4Sy7ZGYjFWQhDawSSqt57w33JsYepXO6fxbPzWcv1ZIKWuZDEwlv
9iTFdKYdbQfI3yCGXRA78H92glX+b+TrN055f3vM8A/rE/5uPvuH49TXfD2Cw/XIWMj4zpWxWJ1B
CJUjSEZKt3seoGbIXOwms/MIcRT6Al/1viGk0CgrdlcaXAcTKF/Sutrc/3jaY2NLQWIjHHaFRISn
fJ6huQJ0y/8wwZir52itBi5AR4IOaLuarl1GFxC2NPhIYBHzhmLew8gI19zZr5RZn2viJOG0GKfB
XKXG6xHdMctZjA7y+KMcxHm4QVTM/2wnRyw2Hvjebrshm4gpGSPHs4NHnf/854bE5wKRfZKBHI/W
bfk+IdxF9Gp7MOC+W8E7p9HTR2HzsIiY1vDZAlOoIKQ37yCqMI0uP9M7HDbNNzAwDzzqMJbyxtB5
zzQBGesm8X03+G+jZepcBbZcPuyiX65V6ryy1N1ycTy+5MrDVImDe/if02VhuEG6F2heD8GuwObL
cK61cE/TkaHebLiGEn0vqLruuZQvtjAmLSzlKhMU2hhOWMZqxR6VRzMxk0N0GsDZgFiorR0RayRW
XyhEpRfgrCkFmA2ycy2xkyr2Zr3BAPKJ8mwDdiOLEDx4jfnf3t9yz3D2RZ7lVhRcmfraEuimpoSp
XtH6mNz0o4reU4tDaVBPY75OC/6QH95HOatzXJmrIetnRrEqUtzXIhHpBDTdaC0b2AewNPQgI1hq
yJp9BPQ/wGNBFErrdNbTIflF0kvXdz0D443kn/cNxwQyfZF8EWL+dnfdS3SD8CpuoQ+CY5bebT/Y
k+bpHT8lGBr38Go+zx/MGTUrbLU6bsYmM9s5oNHkumU9260yKwIzO4Yr52XTV9PeUZXwL3qbg6ld
tuDudJKqu7m9dVNFUhKdjuoiOMOuiqLHis80djqAGLK1tEDHybj5p2eyhLa7nmHOXFGrD0ohJqPY
s8zOxhgrRgekJ2cvEGf7JqLy5WDVb7GpvRvgLhWFz9D7gSuYDTVdaJvTgIZo6pKwGnspf4qHVFTu
RgP+eUdcdNeu+H72VXjyx9+aZIV6kHVgpEDEeOsNbxXUc4wzh7pnsk7v+Bt0aJf23V+FoSdiK/lf
o3wHE0ErNO/x67AYXSUMIpx1BY8lBOzd2N13eOQMEoQR5xd3NuaWe0Q27KLcUsFw19B/9qhz8VYy
61L6v5i6Lc/xBh5MLcKb5Y5GuT4ndxaKkkQbiJx1M5VU3OJzxL/Z2xrLa5mxDoZmH9QVo6fJ46YB
eiP04YqlRjMDH9+t5zNJdTKLGHMYzFg3C3KIDzZ41SKIXuYvhNWfwRdwdDwI0tDMFKKZUa+f2c1F
RxI7fZLlKRmNZsRqLcVHI0khID+wAKb+CzH+5b9S9ykYz+QPoASSwXtZB81GdmTIGfAR/AECDF2U
7ac8ErPGzDlnWCY7A28REu+A+8E76W5Y+rOIL+KswsLYaW5eIChnN5ChdnwRVlSO7EQid8eAT/X2
1+JspvowQElJ8BDMw55+vBlj4w+srC2ZX5Jhig6VXefbs6RyirakgA1aqHhWoV+QWKhXicOALnSN
58GbV8ngN8FZcyiH9lSWIAZjvSngufgZUnk9GGhuiUPiHK/7MJ4yN7zp6z/cEidmLwiL/vhKctAH
y0hV3aFQLvDZPGymg2JhgxksxnIXsq/ZLqnXnpbkqBsmoXn/14vZVJ6oyJS6T1CUbJNur0KUonPW
0DU+f+gNf5wt5JOT91C+OsBFceO7zQP+gAIPumuYf3dPPoHPKHvs1X3mqKPJT0qzD9kyCrlDRyPj
TaT1tFZg43pqxgmD/5JocqyOHy8zKTRpvKJmIjTRL1WkYkHJ90XvplZETwnZSViv5r4HVVONejgx
LJwaRMmYuxdtx9CGTmSGx1kXV7SUkUGHbAD3reyVAbCEMSQ333ozxcmaGuqvVqN5LV6p6oufxJoy
eP2kV38dilxtLMT4zkUM14ss6QMTeJUbfTsAWA7TDpnTaHC+uTaSylZI06T914yMVN98X82V13RE
FndBf7jOkSxWTWZLscBKsXjILAhhRTGjXHNta0xziVCjeYIDhMOrMInISfHOMauW7GF5pB1s5nHN
6SBoc9+tJv34vRV/FA3wjk4IOPPTqzI+83P8ZuVannh6dFyEpTJyoSHpUd15OrnnqhaRgK9oBRZl
TMnDkujZS8MwK6Ebgss/clrxosH0dr9AdQVG70V0g7fJ/dicuAVVsnOXewsky6zDz+muaOzCd2jW
0nv70VhK8tP4/XKx4Xdl/fCUUT4irqbGgPH+4mtoSGUpDxvqWuklrynphrAG3jQEtkqd6xGUIhzR
60vDEQCKRIwTmQsTdhVNMa1VLzxXWPBGbD7sSrXbWMZXK7GwrHWtRwOrjOXFNFpV0heClo6g2cb9
Inbu4hzOt6WXRXfn/M3LPHSmOu/TwT+QGl7+Epmys5IIouvGRkR6sJfxW/7HLuCL4+dZzv90GjJg
A+I2pHgdtspEXZl9C7reIN8KpnFq1RX4ZlFa270UsrCZ72zJzgpT6P8bFiQJ4DSYiBVsB6H/rwQs
v5LoAsdPx/g8k7i55NtTfnFG1yhWIhagyVjN4zFtlQG2HXZVP1aj6so9I67l253ZbwSN6P3MolDT
VaNjeJwSJmeC6WrNkUudl0BLLYKByxajzHYUdlB0Oad1O4nY6wnmcmVeVahDggmVnRK2pdcN92A3
7MTQSXDQpS8n7PlwufGv054Ra/n8StWxBqHUnxuAVCnr6ukssB1c1DM7lSP2meqQtOsrJXWj+Vna
0L/APIxoKBKkc2rmwEaD84xFJvI+vZH6E7QvIWBO3Cm+oqvt6T9QRwjKSHxVylWqR4iOaZL9M+pk
7NZMBG3cG+rdKNOJpGwEmZA+7UlmSrknjnrU0cZiS5u5m46q5v4iIUz6GRLpd8dMOK42dQyxkVnd
iZ3szz+XBiAlX2QVTSJ1GItPzD87Nq8BHhwneAm+RwkNWenx4KBYacnf7QOaCy2hbfEGnUch2SVb
JBAYBPdpsKgzbLz3PUs0gSLPr/W9T56ZJ80WhNnsShWF8Tp4b3rY2/CYmtMAbcK1sQNM+vkyzNLA
PHlHBosaUhuwuTfihbLvmIrnpan/kzDpEKkM4NEi4StJA4ByQU54L5p5jTEOycuAlCGfoxKXiS2W
E0hqEQNTUk08MwgsjW6sA+LPPaC6baLWJNvVDmQOGYAcFDtuyePQ2ntI78tMH6sfB9NiMSNNVew7
CEx1uKe9a6r3h3lk8pUhS9OtU/EhK2ZIUi7bdjm6KoOlqMIlUmzoty4lC2/TMJfKO5WjY0+IowGQ
dGB1gVGQjWJcqU6Qm9ix5DRRMj3eRLd7iBjHJMbVL1i1odFmSdMJQ3BGeXhlvtDcoDrRP6ZE5dCW
EPFa7h/lRrQLIqMQiDMC9/FC+EKSlCJz9GNrQZBiDS9V3k2r7djO+c/YuiAI75NSkYrhNruXuVJ9
1zwM18FJwbqer/yhJIPKJ1f38UA/jjuim+4VjciQLKcRvArixkr5qOQgVn765/DFgrjAw9Gatit8
cTzkyx9DvvhX6XArkLBKN7n9QP/nuzxXZ3Tz7CRPrwk0GQJi7uxVDSqGfXbWZYNfIykHyA9VnxOi
sBcktKX3XCJ+E72c781eKUUncCOkIGin7htNSttC2Id4hItQlPNkX7VATHsS0kzVuDSynUZ0j4Ad
eT5rALhxgqUZAiJoGLf1pQxpCUcdVUPOqRBFdsNC75T69YIQ2C7Sle0GZzduSJhueya1b2auMymh
zkleo5tOfyygsFJSPtF+jF35ZZ/AILU5PVe59/EgK7BRuyjtfOQ+Iq2KiymEHRIJoKwxb19/BehJ
awqWl9syhRie/lgw47l2GrBmhtBaRuRcnu7zF/5+Z8n7SpGCvPFA2CTLjPdKiX2oKwszkyd9oGIL
cTqyoEM37TXCEVl9x2EFj1FvvZhrePYYIpUXIpTB3cXD12kUlYk7rtv2EX2kqqH3IFXKZj50mZlr
cKwkyDvRwUTHjifI8x5YLL8rNhwanXgvMBxcdBcmXgXrDH5nU52BpSwawKnBkpM4PCWNI970T8pQ
1+ri9S25XgKcnOtD4aev+h0+IEa67hd/vbsKvfpq7tm5mHf/nPyy/hwUcBJejT8/XzSgyePEjvuE
Bvt5k2Be+iCtPj+Di+AF4GtfNeoeAZe9fhX+0XAk9mrh/Vv/uBSi7BEdrqHg5tdIlGFKVortNI3P
qp4185yKfL2kKy8r0Mvm6gZ84qS43HggcwMJirpSVTrmiNOQ3W5MSnLeMm+8NVoyGfj9duVifibu
VwYTFRK5U3tROvTwJuzjW6jE7/myy60bfbH9ryP5IQKSQtbk0PKmxmxdZkaZHRGHFc75BxFDP4Eh
xczNL97fispHbHgodGHWGs8KiihApQQJOg5x0P3LdG2dyTHFohe+ej7grbpEatM9Y4o0KEsErW0O
bNVTnIwBrdMskkA6O4CpGpFwdBozqCSQf8xMv9i5RQIASn9LOe03+rsfnPP78QQskHhj5XlkWlPb
aWg5jqnVTuPkgijJVAD3sdO4Qm26eosgRT53jXXyTMDRfWri+Z6R9NdLdsrRNhxbnRmjsocgeXib
oC+RZ1KWVmvoINx0WAEvcpoxvGuEuJp3Pndu6p1tBjKHnShan13n+suXsX/N3ou8rn/KFcQxdjzG
xGE4+1GJcVPz4vAbjc+E1mGNXCqRPYJk+ckZqGTFeZbZ0DoYX5/EKDoNSVFjuoRnbbuAgbNtQP4E
P4HlP2H+7V7gv4ghYTZeQ3ApelqA3Px1rcJr3CJmmxvzsJaJsatU7ejsX+HEUIxCUazPykGq7yoo
Fp6B337i8WrTbnwSd0D3nwQISPZuYEzXcRRhI9VJjb9GKYU1JYdUohNJjc0S+5m4jzT84RJshuP0
SH/dtX7hp1O0N2qnPju+KupIfLMOl6kiFMz8poabDJrr1YRNDtmYLaHGaVZRxoUcy2+ILLBA4zaU
qXq7EqG+eSBrgMWjrskolfFRXr1RQqtv7QHDtpO7+ymm2UJNM6HuYi5zCXPyFLIPnFj+BXoNHDLO
hVEq8dmUygJAcmBKEPTVmOoorJHZF1FivvVX35N+78VebyHr6S6vJ9jsMNXUhYccMArtDTq6+vCE
+WxTjMBC5QIw/2YU14byWJZeCKN5W+jZYvOyii+3w1juv1f4mm1pmknfAW0aa/8R0L+0HQwazfP6
vXIjRseSPnQECdcIJ2ke6R+j5PIcA+UW7YjGfprSdA6CAKf2maW3GyFvqGoX8FVgFOOj+kmCTq2T
j9+rcBKIML4L6Z2Q7pI1XyXUkiAcn4TB3L7f2yde4dHjkZ503E4WI6PiGULT4Dqf+gJV7V7ya6DH
cqd6+4G5Ha2cYLNCIJBVpzgP/YethRhihvRXeWJanWie4dchTW5afIfHVhgOtQy9D6oWVDd4A4nx
glWHkNmFlJlKc0F6JuSVI2wxMs38JdxW4ydBkWthXL91HNxBa6n8ymlL2hspTqqvqDJcpXr6Pyp6
IjvDgfx42NlvT206dHIEiRWsNx865XnNR7vFg7tP9QjT9kRTi3t/MlLoFqniLDiOrNW7z1+efMH2
SR+mv4HLM+EhLk1PoMU7fJNa5Rb68dJ2tj2eEDks7q6nzrdTAqQmzZUYIiWUkapsxaa/jMlIsRyL
Ua0h34ciF/ahp0C5oUwp7aR/av1j3oAUEO1epbq5VyEBQsWNrBbVDXlDODpK4nNvyQyj+NdxSfrm
fpXqVNyKE75loMzBc0LHqeGz0gvGQcN3QnvoAl1JACtSpqzfsOjJZ7TUCbbAstO8vb4snPOGIO5x
A08qA1QGX5fnodrvCybCR0xWSg25/iJeXHKASY+4chiN0O8+hm5iOGmrAtcP/c8v1oswDygpFph8
GqR5DgqaewahK63FImKGeCZghQO73U1p4DJkr9p6ZAi3Xf1cow4ea/g/HPuRqrYMt8Klg6S1e6JA
pxPtVYRiOYrPxEarQaAUAkEslc0a1zi6Bo2wSPSM8vpXJlnAuFnkIK+m5uSuZybs/F+BAjyiByNu
TC/llGvBDeN9VNM7nyxhgw0W8Hem6b8aiN8cFZpj4l7j5QmvgBLWs5qVr/rRwFS0oJ/f5XFIxi0Y
4vcjPVhAhnM63VFJ24dXbESuzj06mrGwXMPoq2NGkQGEvzXW6UEYdOLu42hvOOsk+uPvD2Z4J7Rf
UH9r6Z2s8C6PaRa/LXzTupMWptVhQClLB+Fo2NfMh4KoXlNTaYSOPI0BNx0fPWcw/QZWKjBKD5Xc
V6xLUD+i4iMWgqIXOT1REYXdPy1fzfkPGKI82XI/7BvI+Omn/EGQ6IYQxuKX+tcvm8bxji5xACm/
dGYtc7ocpXN3gO3JirxfMKfa9CN11bcu1iDoBZwqCez/g6XMnP3ryugbCg1odH4quLsnl3AUfRO9
hfqVLkwIhh1T2AeBRHTt/R6TgvS6hChRDgzzOZHjBhmZU1NCoy22HjWkOVPiF9s/vjJv70UK5Vg8
nskxuZ/JpbEcIxMvKTZAkN4Ln5yUY7jij1wNpt8vpdq/1Rkpn+O5XtG4usEx3ZnEhselBoQ5FRAC
YLEbqPs5MpCpEVhJOPp6QGPLnDJwVhMXyZJ6o8HSQGt4ACwCKuyZoRuTnGb3KRAg023wNlzP0Zyk
/xFL+Uhn3d/ATqJ/UAdoOctsuD7I7jAVFlwaygXuLYaNyY8kMxeqGirpwYpcm3g7stEIa5vJ6W9U
HCBde3YP/hRPrNRmch4+HWbVpzzIp2QWBIouletMdb3lGsOwvuzfJ+ZECQr+bz1sye5+ZmE8NbIY
bswhLc/dfpu6LXWK60YYzlXndAtETLRTY5FztBk5YzFKyKlNRbXUFaPVgv6rZcgL7KbhCId+raqM
lBoUnWtteCXMR//exs4SFPzj5841gWAJ9u5Ls6wGWVbT0wx1wiho6JgcTxWCOC/2UK4M2sf1mdWO
Qioi/mLg0voAdz2CukuIFaSYleV3wFIEnPm3q4qgj3v0WxqVEmaaLtEUi4XaMdvpn/mYqSVKNyYk
HIyqjBBnPoxoL4jSCj5U+TDrhkw2wrMYpB9ZQ7KLe+R27nbKrDylviZfrcXaXdvISApgTQf37vgI
RUXCFmHTj0o0FssGPg6BHNuhTfi0l2NCb5ciRYs01l1RE2XLkrrewmeMfo1CWYK+UgsREiuIZzWm
tLkL0R58vDaDAQ46KFfAwX8CKdQ78a3SgkV5fDnyYZSXrny7zM2tEZ2itdGOJqFDIDH5anCQVbbF
uZjuP/3mh/iEt84NMRDn6Wyi99vtRQ2IhEP6ey3DSrY8v+3FUvQ4oi2tsZpIMTLtT/x5bccH7xRO
cME9mdNnUzVF4yIVbpi6TtIYexuGLeJv2W2YMQsg+RLnPrHQIdhcDvacVgu5PMLJnAEneSoWBcVw
csBJVgha2fhUeqZ5HJAIOLXX4opBB2X3ZPxRyToRjmoDv83uLaSx+EoFFMB3A0Onl2IQEbckBboy
qQ32nocdP7BikEMXdKgH6FmdzBmW0mfu4ZTHHHOPDjygqKUFrbNDPb4Ipr7iNXP2xDsVEQpteetd
VkuNv6sx+fvxGhJ8/wnrxvdOMMootEr1JyVXROuGx+2TLeZtNwBWmQldGNiNTnh22TKYLztUo3ZU
6IqR/3FsagS9au/gcIBe7ney8sMnH/Eo0r8atk/W59RQYmNDZbPAry+8iAQ6bQLFGRhh4XMUkRpX
pfe1qJSM4N5eKf1qWq0OhcJybTSeNNSys72RRNNNmzufib5hYCZMmbhg9KwF2REr2te6DnktOV8O
GXRaEa2ME3nSgPng9MQtwfelbMBfZBbrD5Vj0fi/FIK285PnHCuy+4oafjSrvNQTy9DquDCcRF5q
ioQJk1P8UL4TLp8dOvYfNfyU+JoLUglSI+qD0C3UDqwnjy3jctaG2u43Ni6tCeK2G6TzV50Tp8e6
6bQEJo7JyVCzBrTsFPdPhNKrYzScgLtKxi1RpXVs/7dsI62tchIWQaW4U7A+SMXBUyYc+Su8cF7M
ZCLCpOyPnLUhImIWLD1gZzW7i/ITuPVwj5bIdUcBMtGyIAAgplZ1Gi4Ctqx96/yVWzYLTYkmrTtz
GE4fSX7xt3ANhAo5+nO+LuemI3EpBPut6+qBduKreckvf2H+qb+pDaOpXesuMBTOvK9vsDDnPhzm
J1Rn50ETlCvmYLyELdunTVz4bxf8C3ZqrBA+X+KdGFl1P3WH1O9NPN2YTyfHr9bOEVrSuMIBOvYU
UKhv3tNlyv1woPGJEF1EbDZr751wUsotqu90PgNW/CadQRR7XZeoeQfl7qyrO3vWGA9uZbG2lAq4
DPwQWXdaK6pZw+IGgGxDwQKO3KSNLptKEuzqKsatGs+rCDN7jT5hKXRsyT3SySXzavQMqSzKCZHS
ZbMMrQ8dBfl/laVenUgFkCcwCexBn6ucYCoWOXDHWc6QOEDoVuQEjh+jKcJ2GjPbIyrrH6lLFy51
EuV8NysylYwYeeesmMoOksS66dAnmTsgGQvi0/JBRWtymhV4qycbPDS+PPAlNlQOGaUJa7IdfN0T
7uzcF1VVdzLt++AJdgqg/gvm3rEUB0MsegJ6nwU5fOYrvCvYWfwR5k3fj924fjVm9KCc7iu87ceS
GIwYUTLfD1p6zYBvV9RaLUikxH8MgSevzw6Fv8KBwW9joxHO59c0209DWVKOefYLELbDrne5mxBe
23YuqmPvPz/K126gqKuDPkVlR2MorW7TYQtSa/+lyUlWFRE0uYdF1xX/zkl1/U4WVZWjmL1yWj8W
Eups98Z3zXg302+qc3wehr4XgiTOEGldjohZ6ETuhRTqv7YMdfCtB+7srTZ+seVAoHsJh60NPf7x
Sb5RX2MVMfW33sQgfxyfS+FDaljICPHQwzT4UyiMazf3i8Ws4Bmpug7v1ZeJKQ/KnAzoxLLcLK41
ixd4BpCMJZrapovocbKdzkJ1Wbf44I8m37aC9SvizryEz/hfp+rLfo4tb/fvdpGEqoJhvRLUwVhw
vVWJNDPkHNd6r+4yXSn7sCZMzcKSsvGCVSwtFA2FhcCVKNbwPhAc3zfqLKlJqi3NuuvFT1WoWlpm
ClCkTTkt61fVk2Kvz8xVI+46hPYWnNuGka4m2d25eQbNrp8/xY6IV6QFidWW/HOuQv/7SqxrADhI
a89U7+vLuX3j2w1aWVBnj/BiWuY3jizSly25jyOh67MaBCrfdQR4+qQMXcpDojhEo+mIUAWQzGXL
sjyuWTdhtpUp9yafF0PGZXhF2p43r/rjSEoahEHjaWYjyzPMTGFk1R1zGfQ+stONZGzbKK60EAzc
Yb6b3yJ9+4ukZMcU4p+PMRZQDa2S3jnzcc0IXEFXLqYLbikY5j/VS2g+F8oLWeKT2joBQXJz8+2q
VSE6UT0/uvKc7wM0bAH9W+WEKscfO9zFwuVj7yPapRb1VyyWCvEP42oPa11OY24zV/PzLv7CN8ZI
+eiOnlLPbd7Pb8nmlckB6dS8Z07zxpvDIvAHej9s7P24YakXzPLx2lX4NGG/fSm65EO7yI8Y5EVs
vofZHPzNCFIkci7VCSCcsRBXDPyQHjXKyIBW1jWaQKvHl5AtHJXg8r64lILxjsCapH3qDTuzV1cE
arx8dPn2ZToHlyd3VT79bZ+V/p5HvP0rAODjexRQze3sWLRsMWHZXM9Ed72dPIezQWLxv99zKMv+
Q+V7GYXKWBGZP6F2Gf8dsAR2a1T36slmdMj1nCj5cF8s2dkvzVwCki8YTgkVfwgrQ5xQ1p51gr1c
DRa2eTBOu54ZZl51bkLaDbPMFP5YvyGDEA6Y/S4BeEfpWils83fulYdy/opqxBmKju+PTgLyr6Bb
lM79fRbE206GuCwe4rnEnQHWEgBRyBp/hQ7zlx9eaK3jg3FqMz4TdU69/j04VnFd84sHn9ByIZqd
xd7Oy93amKbePTau7+bz/YIC5VUZwzkZ1HjDpyFoDMdo/csslMvk20DtfhLnolNR44BlKLvrNFhS
fobGjwcw5ZWdREE/6JNvetKLV3phM/lAOJQ1jQMoUXlW99M6cn2h7qUynUYHdKeG5ds77qbS5oid
U8XPVYPmzBWxX5e0RdFUZoiBejK7eUiNZEpaeIR9pv1n3xot/K50FJpGr0XSZjJWNYnpohtaFLmm
SMHKCo/AsN4bQJrePJmKcz7RzcaCXAmQpyM6GImOM3f9xx3ty1HP45hZWjYYyIQ1ERk/WFuJ5qoY
9l0TClFIjP56mU2mhkTCM8ztTTgOfc1pgTAvFQ08UGibfCccqUeClAn8UUDDuG3fAn6DCYEEdeTr
dguqHXxCVURSTIV3kTVEoVSI+AvtMxlCjrXpWQBfSdKdRa+oenlgFqu71ygpcz3y+Yg0pzSCJsK4
R6MsXpD/EQ4OGi/1y7eOwQ7Hh8EFrpd135F1d/uZYuXyBub6oHw06K6TTWt9oKDwx3qMlD8xl1fY
uoHO5Jo+e3UkNP/B4YWSCdURTmUjNW1E4GJ48RYDbVk2sQtNh+DRvaYqIlm0DmN3tjU4vY+y2Dy6
eD6Nt1Z34YMXKPvQoHAcsSmtworlk+/GQgf50ktACHkQalab+9A5zfZqy5Sgr6uewzqn1UPBwTZQ
Din8skBZfGhUGfWON+iiR23+K9nwaDFChiB+CfDaVf74rnGS+EFdkBt1nuLU42O+G/zmpLjts+gi
e1tvGsP1n6JkfBm2wEXjsEcVBdU3gGyyUwiaS8ThmcaIea2pp1SllZ7VLfKCfUl1003CRCR/C6nq
TZV/l8hVO1cQ6j/7Op+ggFrxcjA25k2HKtO+zZRccAOxWaEXCy2sppyGOITHThT6FpP8c7RaF/zW
6ohGer4P2d4L9Q1qfY1r0q03FPMnQ7UJ2cBTvTv2n+m6MqZ3h9dgmBbwXEKFtnVYxB+FSt1Mvlnr
HB6O8YFWPjJ2BBltMtEFPz1DXqmJb/YrkKOaBJQVs54OPDITFyItWC+ed7lh+qetIKJNP0FidKle
X7963lbi9JAqLa1SY7XpfTmFIMBvRCAuQT7yFQmOxJxhYkjrBp2NQajPmBCCDbGXTusqaxOYjqvc
HUQQ0ES2l1BX/6UiKfcWgfGRrVxMYcjW83R/YnTL8EWdJP2icCpnt9HCRbA23AafQsDLCxyPvule
3ulmeBaleS7FhKOlWEPXLq1c6WQsoBlA/aQtPE5H+cliMenTJTb1CQr2/gFbWevnipcU+FyTqmnL
ICszMGOt4AA0xfzAXZw9VCHMUyW+L6yIB6hijWtCofeFWOhJMxRkj4LfcjdX9XCryGmBXPwYuiMC
QgxcvPzOiUU3sSROEvvroqKISscmpkUrQ9+Snsi/+pXsXbLRNscRNmNUJmkMx3R6d57UO/eV1w1l
50TuDtZqSEthbLGyyTxdJql+6drnPMzWJywrzZvoRNaM3bATGCH+Rihr4jSKXjvRQbUE0zIDk1NK
T7vJx/vZYZvzieGb0oBQlgSOhxagdrqZsFNsAb4qEIZ0Cx2wzKznwUmX8mp4YEANCxOf4tf02bVw
+9kV+bOkgzZ3vzPKJwxNLL3FpZhRRVvEFuz0a693u5+MgbOiU5JyJp2cKjtmhED+KD0onaenhxiM
enhMDIyq2n6plMKtAeHyuqp2C1TJFGczzsSpezgfb1jx3DQMvD47ATTlrErDClYJoYvjYvFRiqjH
+p2yVe4kBrp0KhTInsp9DZ+DW5fk62Ohgtmniony1NePLSUn5xKrOpNoxa9l/xAoKHJ4AIEGEskd
X2Dp1enhOg92r+bLH9Zo7T7t5QiXkvb6j0ZzXROjZGPF/K4fGsWF+k0DBmkfjB73fD7zC+GqqAwP
cVi5XPviCXDpTLDfF1j8Ojo4ksOm1tfZvYJ9KmrhGxa8BTtjzsAUJiSKwLaSYDlcYLeRAoZPXQCw
tKpXr17CRpTOV56qPk6MH8DbKDiaHfhyagMfoSTtlksuAscdRtoCU4fJqh/Ta7zGz2AyTY5r5qUo
0RxaI6YUSr7dIWz8AvLcAAGu5hK8d3ghfgJBEv3DG/ZZFXaIUdGXSKF8hbcI9UhbvlfIOwAsSIMF
tgVChgnaJAua/3jF22uOCjQHNfbFm114jFrSwFvQUu0jC0cCqKrcM3/xO8E2VzkesqnWXV0qSG5t
iwTaAy+nGuspNLZLQ3DaO5ORKVL88bpC5/WdOYhsOHK5Jw1ZhmT29TVqPAUefTF9WiGEIW3GTHym
h5/+hNv0st2LGg7CcI/QCTREH2wRTlM1jMVdid1DlGxB/ypHTpinrX1r+RQMOk7AoAdDLKus6aNA
CMon0KO3i7xAO0wFFekfCx0iwRObwnHojDAJ7vEKcL489KLX4snWLyzexXAdQ9vFYRgNvtQC+tl6
hBYSn5kBlh8GqhNmXm42plMyznQeF5V+xexpuT0i+6xVHoNpUySNB/x0u2Sodwzt/pd68yuAB2sm
oJGRgoXrjVkI0U4FYo89Kbl64Fi+EfWEwzR+K9a5s0GhvXMNQ0nBOpPEH+Vvt/4Ak9Cn9zCc90aX
JOZlA5T+QdqcGjuneNBDIEh7ge8szdQfIbWCNE/+JggBkpSQw97ve0ESgeJB38We2kqN3rGd/18a
dmPrKE+KgZ36HPtM9GtAabWOSc++HkvgZ4BV3+cMbmjeA5957ehD4z+AW0Q/6q5NXRzKNlMGo0fJ
N7ZkwNQAYpXgyZ0l0Y8fXNR6xwqfW7xTzJdIyOiL31pSxfxLdOU06oRB8HoWiclLNI5BrcZPEZO8
37vim7wXO4MtAmZff9RFjFRRFnWgN0OAWdEI32dlZXd0biCSheCvNXF/cRLURLMVs+PENFM1wMSl
3mdgijTB3phRO3Wre3XpNofT/jtIlFEdTi3prOF9qkO7B8h0oqS4T44cnAdn0NnUZbY6Tm4i/P/I
bbuqJdRxRBctPkpxXPrK+3BGrvMXGCMILyietOWxFbIO8/SQkt3okq1NjReSVxZbvaWEOY6NWav0
IvOS1YSwObm+QDCZfdfUFRKVqRoEMsrEXDtgIrEOp24ZUhlhi3lDKjSkFU4fA1mo+2LXrcJEHuFA
Pq/sisgeKo0je1oHr03Ic5nzpwT+8ec30VX6paa5G6vl0fipX/3f9pUOenVPy9Y6luqJzt8iACWQ
YDCG78eiEAsHv3ru0BYyyP83d7MDJLhaPw1wA+e0Rui8K1tzBaRIrgZ9DLmSr3WF6s5Jij+X0X8+
pMKbIpCkvVWcF++RrJ1V9yVkGVDXJZN4LtnHCZKM/0JvZ8ueAdXCe2Lx2RgGKNWBMOdE0H5fCPk8
t+8qLok9qjiewuMZTZN+8Hqb2SiJ9ssuVBk8OBHsx1rpGW7xyHhb+DKVfQRyz++vdyH21uJ6SlFq
x8pFZwX1JgU3Flp+QMDLhlvAlaPF+PvB6tQoXbGJnHGjs2AIw58k3lqUFiEn20wsL4yx7iSvqGhu
Eq5eFTDVZhm7j4geLpJj0WPvg3PpGYVtOXMSQ2sIWeDnG0OaVfabsa1NzdWO5yKUdY2ML2BkOsM5
W2Szdh5pVC/L3xM3ZyjrfkvGZfgxt+fhvwLWcnLBQX+xq/frKnBLDK2ZUVOsBNcwn7RFhIAwZ6X7
mV5K+KthpyXD1EQj/IfgipIdcuZjGRaotVORLDuBZJqpncm/gPF9bzoqMlPLD1r5nDbMkWaIKTpv
xwqfk+0DhiD59g8tIG15M9yduPNwXDIokol2ZFitEFq9AsRVMHm2rNZKZiHpiPS5XEq05rDdwNJg
XHuGtP9rxPvDdLF55++q5QbGDgtT6B57r1ETc1H05/bohN2+VJTZyDRlYDC5Ar+cGVBZWCz0o9Fy
a05s4NTJdxxLM4R2QPo1Xv7r2RzjQq+9JGIJMGzu+4paW7CYw5Kg7U4WhDURIq6wUwWR5bZGwZcc
52bc6r0Zb6MOBi0ViZNinW5mKyCsI+5IXfGiXTrA1U6A+Hdo8x3/zcwwZnouxAotEzB+mVkrypCA
sCTRbvmpbXkJsxFBNkRIMH92yexKhC/90NCsPJUGG4c4THR6iJ0sMtz92UW72ywDCqiT4bwjzz7N
/bqnSAqFbBNnJXNR0pfsL1oEPQmHiTYOW8Tmks5BAkRQno6O30XHHA1bdLKUB9ICmzSS1qZvVP78
ODI5ZkrNjkrrMmUbOvsYWsy3u25Rag1gWIMgm1/QKqsvvji5QSEGK7li2bt7z67a7eBDLDC1h13w
BcCMGzzvOq5oYHGvX8nXlBg9nnbKDQZpzQFG4WquYyQmgPRqrA9flMQV/QZYb8cRxjrToPPo1LoQ
kQ28tZgD19mkSzcyyKrpNsh08TFaVqiUX2s1ujzyLV2viyGRVSxZCRg60ugyyblGG7CdJB+84b1h
JSEOL2PZVSf1CzjNUPRnN6RQ32gYUJ2eQY80Q8YrZOBapwq2ViG7vRtzl46Tju/VIioUVTIjVzI7
lSXQeDYCI1Ikwhn1VaN96oeL60oRAvXIFQUHcMS1vwUjjEKuchk18dVX4DnKUosflgbWMxIeMAq2
sXz8CAYSMNXkM7tn+xqDRmhLEmAiR+xiNTUAhh81gaE0RPfU6RdAGD6FrA2z4sJn0asokm3u9e8X
V2BR2raC8qkNmM2rpQH0Aa1L1QuencBtETnRc3n1sBpG40lZqTgAd9WB7UzN2nCctcjaq2xzxOcV
GYOocbvbU0tkz7MqV77Z/wykCD9UesylCcvgg0HgpFjNfDMSgygKY5ppB4bpDm+h5fGNnowo5bvm
pYyG9/+UnUHbI/DOSGH85LDV4t/JQMX+0UAlwymiiRLAmhol+y88Qly7vWb0TLt9l03KdzeyTaYE
DhBbl3xSpUCPGqycXVUZc1IYzAVpUeAeVgRkV2Y7SSUPE+tSIu7vSja6ob6zs9WGTJ0OKRRkkIub
BxcvGtP73vsfsQcqAe0UPIwzw7wdz82Vj8rCJeCeBWGawSSZBUNXYenYd+md0Y2yRTsuokqu1/q9
ae/HP1cxNjH4kyXfc0U0fGjsw/+9ymisZPNBGA5eKBHKZlz8TwqiI/PdmAD5Gmep3ENZ+Wzx9I/J
ni0yCpkMzPuTWvDh0Ebvxs+dJs3xjVjje2dFz89V9h8tz9cfO8c707hwZTVqdPzw1GCuVp9SNu3j
VzlGoK5XTWTsrz6allEAKhHEgl6xsGujgfqzx9v7zJ7ZXXE0lYjKBtsJlGnIVO/7gyoVJONOwpKE
/QrHni7ciU4Yz5FVi7ibEEeZvXJ1o+axZN/Bpv2scHXvJGZE5UZlifvqbtj9JMeU1Ak+Js2qPIO0
gzzzWLYxWo8eGHaJxnqCrevmeEqYxnVsnweVq/u2jPZWeAEKoJ6Ao1sBKtnUAY1W5rSElQf58ZfX
CclhsIdhneJ/5/Uv0wEVog1G7lpveD85VbJKhEdkTMVmSaubCuhhhFfaXPk/KN52MqEXKWKuqvXv
T50S148tHVeYyuAlCpJ0S1XtAw4kx6LkACE1dUYfRRa3rRWGYxf422d2w8sb8Qi25cLJnjjqyR79
tRJOkXECyPdw1UZfZlb7Jde3FLkZxBSkgBCF/JVFp23hHK6y5RcUK3xndzjf7qOH3rbe7bF+ZCxt
bL01mJz8CU4VryZqaXNl75ailDn2z8TK5zoD7IUmw7sx1xVYR27vmXEB3GV+x7fopNJYl6V65mCP
BvrMOeczNnel+FULTpFJ3HHgVAIde2EFhF9FrQghzOIWN+4IFWgNVWlMO6jSyLPga15TXKfpQWLP
+o8WiSRc4jqcsDqNpDwcdIhQTUSb0VCdmtbTTGCRSgwDf3dE73jlETqIo6seRK6gVd/0CeseGwWY
98nKmfmFCFrRNjDgGNUBK2alazPd851IjlGY3+BbyooaFtlpexl2W8MckH8V9xKzbYR2r+4L0YCe
bpk7tsi9LsGRHS3D0cvrjQzmytZtHzqujLF4GG2HMQOL8m4QUVsa03KB8cM4WVJaFGmw2hxYlVSp
zvUjP+tEiNHyexy3dtUHsBCoBHcMvOWOJ6U/6jJqISD1CDYiXO7oSuwxJF7TPB7syqywz6/gcye3
h1kjQb1B303BknuHqD42gkd09XzPQtPXfc1D4SMugQcaWMdcV10VibOMQkDKDk06OmzKSAxDyvx5
T57FMsAhN5ogzp5IqSuHJiXFqy45xZdEa8K5f26ZLgqFpE32j/dEEDu+YsIBrhBd5jUb+ABAWsye
oia3H8Z2NxLb+OJJWM187aUmS06KIZw3D53WSd6Nx8ApZFQq9Ps3X8eCWpqZYFuJBoFjMxaX3POC
m7Sygz+KACe4IWTjQpf+bA1OAy7UOqw1vZiuvZshC9TsRbeYklqsMMx2SwrB3BqINbw4ugq9hCix
R3oabPoizpUpnJ9G6CcftmrjN5qFLPw2jD2+07zs7o9pg7QyovRtlDq/kpxqLWxoBCAqCL+cb+fO
n79FDSd0UlvNo/g+inQ23U3wMaPcHlmVf7LR18hCuvSNQctt/IcCzur6/N2hZDpT8cGD6RV/0Lug
OEYr16lzfD6NkSwJO/NxCU01BIFPiRyzrKxflleSnkLLA/3Wqksvz3BVq1S6AeeAxi8Si9ilZugw
Xu1wVCj8+c+LSkAbt2gP4PUYKfCokY5uYprjqd1Ou0RZrsrNv9bqm/d8BEDjeimZIkVFeEs9hlmT
h98bSogjmz1LeTGFnwAfI36CZgRQ2/7FcBUM7A8iy8g/Qe71l46Y9RyUzYVbqK1tTgXdz/iEvWKZ
xOLwjWNQHcl+nXbVNBsOHCQBTbvT822ye/wjQEtW5AqO/+smM1dmZ4osLsIXc4Qb2M7D3vuYyiwX
uNlvjL/nhuucAwjd37qY7nxeEcgc/2lTdSJXvr1pp+UIrip4/1Q2sFAA1trswuDa0seFzLj8rJhi
5yyA8ObkQJekAZ4CBeuZqUo7HMBvmxzMWTSpRxPDArfydaaVunLcC4qQA/dcFZLUdc/5kVyJM9nS
nqv9W9wT//zoE/42bvHpohNNLWCUmD46n4z/h69/GdDgl8Wc0Wld7oAvg9fyKQUUj3FO/eoSGRkE
ipaOrvVhNdnHHVCDqxQTjgTuK4wbQR9kVFFndyaTHzjJRVpN3t6VwxZyoS1h2Be8aTOc8a7C4Lip
102c2duwFEy7JAzT6xbUxI9k5WslET0LFfElwp79cNl+qvS9LH1AJwaNX1Jq1IsebuIuHN7K22hs
YnjHq4WFm/v+iVsUwPmj8cBCH9yGgofG9SOeIBDeB+YkX0IbvWoDwdJn/j+NtFTyyYGjOUYJv83g
GSvDK8XqFcapFcE941X2lnKDXppcxRDdyS5nUIZ/d9hdu2mUWgSFwGsqR4pjvBUoKlBtW9SEuKwF
QkiuVDYdXjZNDt92VjvMNJkvLKVjo7AmHPak3lG8EQr0GonCa4s8139xJwa7EnMXjKEIkB4PBYSJ
QaIj4jXENOAJ0AdwPpbXYzXI2fL+IlPIlyVNZTStjf2feLtnn2HQZFjk9Uu7PD4R8tNerh0pkhou
8V9aBHg/Rv55bEZewvg3R8wor5ps3SN8TFkGgnef2fQDM13wjvbfi6W6xTliZ0I+/hwCYwX2N23p
U73pvFT1caPsevRelrzwj0ooQEu60l+m2n61SbaDIouO5ri5N4Ic+bxi7zJdzsIX0uwBCkwVqIGz
M3cluYwmPmHv9yLfTxOKO0KU0hX7/yGnFB4E0Wfw6uv3B0dcKOZYeFpoV2VZSqVypAJz+aemgtbc
0HXAE2MgjTxnChHK2cCCKdt0lLkbyMfJda+KHAnQy1DwoBNa5qLPCClK6+0Y+Xj9sNz/UQe/4sza
YSywvqVmN2c2GbkdWAAv+aye4b7ZDgjY2kcMuH2R46O67zWhygP0Wv+pwTjfbgf7XOyS93/hWYMg
3v0reo0cM4Q4USNDdCf7bl5Mhsl7O+KJMOd+WHeZEIKSyS232w0sdeTRiI9eoTD/1akkQhnzxIy+
VpLHFVCxKCw0ozgAKeqKdHUjSTkoeky9ABvatWTMUZflB25REtGCredFTBlKJgqZcxliTmS1LR28
kCg3d0rcjMvpN82LuCA3SUAdegPCJ8cZhMfuCvQXY7vSpnUebXpWFrBnlGgPsuLaTZrQKCTx8wGy
65Oqk0r9woRQr98LjYW/l96j0oN8JnglIWKytuzA6wbv1uGzfSrG32ymqgbi6YS/kXDb9UEX52WG
MsT2XHGDXZaTJRnMkjkHgEteGMB231qi2VWQgYDa7+YZh5QbRrRSOoNHLtSaQCpfm51PabVOdy0Z
S0vsu5cR6yf0SmqTpJuB6vwW+Bu78vtVLN3REXalH0EpmW1IvqmZBrVlWTr960503kF7Jo/cMnqT
TEykGFppO14k9/hxAoLIjrFRIiTQzhEqUzl6W/nGYDciNKckIBIff53ziZoQHoLnotfUg2F5jk1Q
CN1RhJRJWWwcLzf+vuVhYSyFtk4upP2BVaMoyW+wRmgUOF1qSpo9bIPhrsGqcuT2I/LdmzcqfV+h
tZfw+lPTHbkIozw91c7veMHpo5Kp2lP7aRcNDl19juBTHlE4gISu48lcjVJLS7tupUeE44W3pQED
4OpA9L4EXFmMpDsKHpT5vKQob3miqC4PzozFOGS4FGEYX9cpB5c9Q2Iiafdddd8VHTzID5B966bX
oFa8D6TmweMYIsvZFt9EkxlUqSnkXY5+7mCerhbjxWhdnUhIf6HlOlaui+N6T2u2a9fGp2MimakC
C5cGIZEhs2T04m365nraTg8+CCpbSW1KP0q214Ky258kip9mwEDJdnnigkDOopYFzmNkiB1ghPtO
xfsvatets0D61BHUOwXRIDoqb9LrlaAnN87wuPyvck5pOHZzqZp4zd+TWQIpGlay087DZgV9t1kD
eNn/o8xgSdjQb2U7SJvA9R/ycbMojr4fDQEEmgcGKgUxZh6OqMfPlQeQpnT0bPqXbNLMYlSLOGEj
8GVygmtHkk6nLWvwKs1ur18LTa4Pq8aO1pyL03977dvk3AwRtkvASiczAgQLGjOs0e1e5VkP5K0+
dCNS/VHJ1O+0am/poW1RB/VH30r3PFHNk6MQ4JqOxEqcclEfc8IgYX6o0i9ggFCs7DT7Crqce8q8
4nd2ZRtwvFKgvt1zKQSlN1Ek7kxUy21d555HMtkupYhG5vHRKJhRckFsgueOSfOXCM+MbYrLB8qm
TCuGsox6+xePTXjdNH7WF+MZUr4SNFupBH+RPHCImgZYKfU06pG9QunDwwmtLCX742HwljlqDjHZ
KH0vkdXLAOcHDyTCURAnhbCebd9WU7906w6iqpPZ8x1MieWYvrLml3wAnl0lJOfFfITKsGxx3yR5
hzzNNFhh3jmpCvFsAkPYwlKQWGmj7e47MwxvNqjpSCYkjd+DM/nzEz5j3YCNVG8PV+hNVaGwIGVI
pA71eqXCp6B46mXxds22hTWVjwbUD5JuO9Jacpk5HNj4a8VBvZAuUKf5sg9/qF6P/M6m+SSp9FMO
ufkvRqjepcvgqVpAyeZExovXybP8cKEuHOntytEWh5/gBVhYSOPsN9XaVXTL41e5tzcmxaqjr5hn
a6ZlOsLWKTcp1WIUIK9GZlVS5oO06lgtYbKsnC1hfV1YrOktf0xQv2gO315+tItwPyRZnZHtatfm
QD+r6tPyzx8VvF/ehWxc3J4fBdcKDEHfzatr4AjAWc1sZ8BvdsE9uC1qy+CYrf87xf1qkrLza9BC
wO/73eALaiUzgeorax49I1HLoRWh2aICvlkZqbtSpzeACv8bn+zzVImKjjfYTg0Z23BpwucLK6oH
ruD7C8Z7LUsT+Xp8DcoMfr1sxPAA7IRCpQWWLJf7FrIQHGxC6iREllnTnBvQnGm9zJ5sddVy5T9W
3IiZsUEo4pdXaWu7rvsGxsqdH63VlW0Sy6F74Gkwz1QL1LrIIq6QiC/EV/xvsHDb/vQz3KzqetUj
YDayP8y0n14uG2iLyzIZk8rDdV/qenDVK7oGy5MJQlOFJ+d44S9OH/LBBTgkDSPdknY3nc5zijg/
dyh2ChAUWSBDXFI66fzOE46K0DIPFLY7qSNJSeIWPF9Emfb3WPaPU9FBGpTRmjzrb5ZOwR7olIO2
5EeCsu57EIESVlRk7m3bDbytKpf9zvpxAzgBUT24XAdxH7u3BBdQLvvSDvpUGKsqXzZ6FuQrJuIX
JXtuer4K7sZ/rz6t7wsay+07DCtZmLjyh5ev7Uq27enPcnNlnnJ689Vs8TN0RBNm+rN67U6MOE82
UfrxnwCuI9oA70cKfY4bWw90uk+o6LhM00xdBDMX9CKqDSNc2EQ/DS4iiMk3qmzUCDb+oE9cwf46
OmPotjANm3w7KUOCj20FrScvjRSHhXVPMDex7yC98pOEL7vAUVikH1VNKbHKMkVIpHeA9mFHePCO
O3yNBp/xXGCFrIh+pNAbYxVMNCfAruvtMEXCPdAfF+qNzCrl1+VTBFub1BuDHdbZ3VLBsbd/WPzA
PtjAI6x+4nAFp9EvzfBItvnaanEkdKNKYcUyovTKh8ojwsFyTa2PL/GQaFfO//aP+CoHGCURvVmU
dlWdqmMJs1elHrMRZDZZTpiAgQqRTxPbdBNIak4UJohBVIlBsYO0QFTi6AwIMOK/IVaV8cBqN6R9
93jq/nHD0GwgmH3kDdKfI5kEXru6dYapzBchMluFW510Abv11KjUQTBEsU7xMcS7Ta8BHmX4hQH5
GDqrjWYoeX8B1i2YsbVpu8LT6DwWvSPOTuYqW74OXH8rIGlhafK8OC4k0/6R4DgmRMlkz8j2b8/4
F3CuSo1VvhMIb6o7f7EKdQPL7TkzGVHth9osC3ai5WbfCCbkkCQui6fzEMkVDkPlGj4Inxflw8sT
JYJGxkiRQjphOCBhvLLL6UtdSc5YrzZatOeIyEnt2btUYnDaj8ewUk/WJYbBoSXnRF5vJNDLJMYf
PcCo8sIqyEhs7BX8VIxnldksfuc4FAmsLUwzp3MqDRlrEFwCT0j5E3n/yTa0J8NvELU1k5QbeJ5W
Gk9h1HOz5THgZTzzyfTemrxvqJCshYfRd1tjhsmg1rwWrJ188EpG2fa16TnBWuRW3rDyolhIfRwo
iJUknLFz7GEJFQwf8FVeyWdXKT+757QFZv6gDDOTZHovK4GVcZdAfy4nU4l7p+OwxkpdIjn8EYHa
iuKUqjoPX5ciMws7xLol1T0O6oegE18oTbfFO2/GSFHlH0FsKZfacQ2qc1TMtX8EgYwz8ZrQMatr
Z6Sqc1vZjjiYuav2nOA4rnCIwMdK3gRMcj6uTgSGcmh5OsAkTo2T66VgRS5cb4hsre0kHBA+AULY
59T6o+7sXN5DNJkYFD27yipzlLs7OCtXvGgBqvTTOVw1EZlGXQEhC0gSyI0ZAPX0Fa/nheAMcVQw
C/aTp/GrFnXDL0CHUspcBV0mNKii4U9rZhF633mvS/XCdH6Hy7I9m4IUkNbElUXG42uVwliIYrUh
Aj0p5qnRlunxdNnTz+S3ZLSCiEDEy7+rxuauG8rsIsDFO0nte3tJx5W5+WRv1MO/DM8Nuu4G+UC7
Em7vgiWjUBqGovLjAnml0O7aR198ZUYhYIrQf/B7oISBh/aneIlqCB6pcKqL2pOUdG4ja+Z5V3CX
VjaN6vvzbaggGFXjozcHZakV4/0/fWCk5cRGOk30fbGoT3nDIzbNrw7GPVghvyZasSXAdee/rwSM
ASG0LN8vbQy60pE+ib+jEe1jOvalsDtdOXvcTg9yQ99dCkcSksk/v0bhpunGLDEG25tGo4x9at2X
rNv6o6N16ljReABQoGO5O4JbEE8FBo4/eOmiMwihntcJac7efOrTgafE/50eJR0+NddrE8zO/QlA
UzvjhTCr4bDaDucj7WlwsPlUmzMpPIM+iM3EFGImE7XyDh3u5rVwiF7mobRUJ5bNo/n/F+NqyShm
n1rBx3NI+9DKfy6CYXbsZMq63YjgSWbCqW6EWXZbX9AVoMckZTikY2fajIPpB/7mDUtynbVT1YPy
ndQF02YVtx5P0JhzCr1eIllp8P5k1B7F77IG8PcMLT2kRFzm0VMFe8Tj1/FWEgQewufAhx9OUozk
R+oI3DTbjubetW9ecw6d6ZR8A9i9f5ktMAza559y+LvUBMZ2Pkgi1phRZRXjYeXyfPbz7FGxFQTa
THvEe7UxzhJxtUhCgT3qjXQBSTuCdtVkl10psvJu0wvsN0cO1+/4tNoq0nnFPK/mtRti9qYd5iWs
AB40gvhgfZX5PaenkcjymNZ8g93upiqRN8CmUSLIA3tk5Qony6RRK1leHHjNVbfa7WSZtTElyagn
usbk6+93ICKA4PtqwYku5iWlD1iPFdPFexpKd4GkNWWlph32dY4LeIVC5QB5QLTeDYuVLWL28bUw
KYXz4gw1EOdwcqyL7G6+9e0r99xePd6hi4fodHR+8RDE/ITR5mEZ6XqnZVsMlD6peUen6sYN5Pzm
3B27WGHgjAq8IWfGt1YidwyNCcHybwMshRM8pZWdnRrvKCzohWB80sLGSzx6Tku/c6bSK2+w++jp
UQ5C20jizXgDCC4d+U7BvQ8Q9NKLtV6q3h/RehhwfrjZF5U37bpBSFWso50Q0cfuTFJ/99jUjJxI
oKIZrLHmRYDDNHmNY/DY6cuxz8FpY6OKPhgH6zP846bP6rDoBOOtQ2aP2mxq6RpuN5xttqFEsD0A
YPrN/wGT49ge6kP9KUdTkiX5XoZGqSi1C5ygCibnpc1tqFT//x2Eotmo8t9xvy6tGCuPuox2EyxE
lDBwLSmYYAW8tze7g/jqJ6iBWEEZdaFi5NfAdevWP66xOK4XrHJyjloCrriPIaqwJOIszFLlFkvY
fc8sZjkyG9tXoFlosRvjcKGp3ypF0jIT0ZMzWr92PyYGU8h2q3hAypDCPMTym+2XxpbnkUaZFjL/
QLo+cSw9/rF0+9Lue9AvfPzEtDfUrcP+j4GaYdUoQzDA8LhKd4HwwAKKNLxj/pT+CXPRhst/Kk8+
fzwruo/BgKLxgMjR1bLIf6eC1ETDzmWt3ZrA1hOr61snB+zZ5tR3qJ/d4vmlR5GafwJKT9wriz1L
mu2thQ2f4pHhbvY/Wkhoj599Zs4PYlkCRIUEu4SQ78Mtpppg2A6FP/QLoVFqOfr15FdllrOZN0OA
9mh2pv/hPL8a3bgMlip6Jx6jyEUGS+ETbDK9asCOMIuZSrisYSyy3tHpZIA+L7BtbVBRcAWZfi/o
Z0tH9um0dWo4sKUe95to9tJJ/sNoiK7y6CG6iX/JtMuQLoW3uj9vStiPBqrQ2T9gD/xM9qGWdWlc
DJc0Kitb1FOYVKTKLZjJv2mT5ajLChaslN5sD8gvNE7Aj7uEJ85gwQPF5G0ppbUInLfU/B193JTM
3htmmEdB4Zb8kOqyGGHIeGGRmoBqzh/bvLboor/oa8qxIh4+a6etQF0fBpeqqxGD7CvD8zHjP9DE
YbWeCZqa2OPjhO1AAOmOfarQhgHZck3nTiY4vflSBedKnjGfk4I38EKV8t5fR5jaVFPCfsDw0jvU
nyIzydR+NaxH+nZUtc3y/OCElyc8boZtonmq8XkWO3Bd2p2K5E/AfWkvWpjzjgwkR+7JotBweY3V
5n309mFI2CM5WGceIXFA5MFf85bZvkejkNqUmsySHUxly7EdFmdWkDmZIKvTWaqowWVSKl+/wD54
EV3/naxg2tTni6DH9aL2Cfac71EFH/VkL5s8aD+tn7wgi9J8k27F9ZGzD0mHVcigE48VTcanPmjf
4DmCs+kk0A/OVEe55G5UIulprl7qU8MzdQM/xzWA4dlunW7ZldCATmGtKtClygKa6HHFQrkzu56a
5NtZXuI39NJf8KdGzUxAfx7/BOHXKHyO1v6aDO2NYrdFhP8L9/3/zOPh/S7EH2+LHxkdin0VUlfu
H9gdJKEoMRjmaNopU4Mk+KELkLlFIaU1/D5Nu+jL2Q58KCaALr5+nA1D8wgQugSyJfaiAEL7xQ9w
sgN+jihzf4yJ6/yjEURpwBmC92cA0bpjJGFltffmRvpd7N7IZ0QXd0ML2M6VHFizDq4w89bRjTHU
2FWIODavcmrHL8UVflpyfwLq3hbljyHFRQn5fMJ6T3QCQjtLGF+hkGPxAz+3D/fKGkzs1D95fJEI
CgDYFyznMKYdRtu0gjNam3PxHWnbbc8BLOwPwC5bP5jSR6lSIzo2JZYaEziIz9JBAQHUtZ7rJRmw
xWnMrDgOZsaNNNh4zzL7kJUCEcDvJNQCP4CprwMVjBa5mPjGJLx8Ypd2USRzI1UbHPyc1ArbgLg4
yVY8x2K2x9dIQSI5QM1ekd+tBcWHLD5QAjrX0AD9PeFYrsugQ2vU5XFtWwsrN9V2SFDkcIwb+txb
tpVWCGwpHzmMVyqY3y4DTETvs5/fUsky7KBnNzo4/9LXXVKARrOAwicp6Z4rWxdeGeGBNuizl56p
MaekL8G4v74FVozYZS+imoRbBfXnGQOjcBzrHz0zOks0H8msCVmSj2jsCbE4XNMwsRLi0nxWzRFS
kLosnitKBt/cOEiTv0nqPs8CGVLgzEEEar9DlAfVP+1IxKqm7jJt4ZUaB57w6e6mecO8AsDfg+kd
2cz/iVC5NtWQB3fWXB3Ohja5nH0MW0nnJ3T2P7jP1KdBdzVzPcAQfHE+zN+L8zh1RH1qOwLLER0z
LRr1dP4mQp0rTQhvsa/ZuS4ofdSb+xMuEr54Y0uwK53nfVvpFmolFCAOyPRXHzIL1WU4tW24TmOJ
y65BgcQXgfxj0hZiZ/RLU2ad/B9vVl7wkOIG6BtGSe99zIB9QAodeEcc+uDuEB1lmVuyPXUCOqiD
Vpi6Tpe3Q5Gzu9ZzVLtrr5k6L68AjvFe1zbkhIHGkQ0e7T71OCcPzkwvG1qiJ5Ziafuv/EdEuHgd
mID+CavNmxQ26joXFe6R6TUWQ1Lvxr55bfkIJQu4CbwNXGuT77J2xerwqtWBZf5aSpKFfRSDntvl
aWUMbvQXdu4pAnLarLqjG9B4dyaOgqsFe9xE5WrTFuFVO1F614wGTEf8JXEkN+kQFVqhYPwqZbxg
Ka2V1PG0/7VY8ClOmpFU8PyOwW8GZT8otD0Ik9pIK7X/qjox6i7DV3zJn+4kkfArsWpLuibeSqZ9
kaXwuWe6aoPVNwfQERbAZaQnRa2G3QrpHnJVkzwkmen7bKdE6UiCFVpXUzQPSN2v3jy6nHBXFcjP
h68wYl24Bb0Qz6AvppEENnVmUhlYlacqgEZCsB2I7zv/TAAEvo8OLPe4QojsX4e3D3aQHu8Zc/f1
6q36RrjROBTOYI8DlREcP8AJtSXD8Q735XzpxvHH89UkHFRvhsyCh/jfOIgyfq0kn3ncpegmB2GC
+ObgKqY+pEwBChuh9DucMtgVvdtMbhJLjk9cMQDaIfwZarWyvgEKD394SCIFpEjoTkxxWWeArZUe
LbquoUe6BGLKp/gEZ0K/R0qSBW72qRJ8pPuPgkFgM71qEQ4L1/By6sZXht6/K8Rb3qRnTljeg1i3
y7JTt98Mb21m6zBqR4UKzQKGmX9axy7pWim5MCRNsONV4MdpSS91ZudQW4FKrB0sOyKzhta1emYg
dScDMxMlzBHA21S9F85dTqWNvqa0ZtAMrqXNzFSDKbfnnRBv90k6RHkLDkJF16zw42pOGEtxvDOf
LA3bFq/hJldLfkLEQjznap3WBJFF/kQjLoUP/qBjPYEaUxPU7TjlFgbRlnS57G6fKPTmYVAbP49o
+ApGY0G4ifNeFUwYIex5emqUim2F5Wz80xIg+BSzPN8hyvrS9DSw5mVtU+AiG655uWiUH0Gxy4J8
euLQxROTf//thK+I0dJTurXEWxvNUO+Vwo2bwZqcWctKnsRAJLDYVnLPvTnaiMRRWMbMASSVtxUC
8J4CP3vv441A9kZxmglROJq3k/mZY+bCY+hS6PISkTsWOrWdSdAEIxU98F8r4v+hJKTYiAsxB16w
eMIskBDOkNuSf864HZQRYg/u2X7oBduIzfzFNlY9pLtF15pPKPtfvEHUz12B4mYYyzIYzHQgiiMf
OMH+HR5iAoVmv3IyjPtxx7HBJN0p8SWyJh6XRLezCNqvVS+Ufk7szoC+gnnDgqSvCaFxF9gX8WvA
N4MCwZ+nZ9ITa9nFPxUqYoqJSZZV+TfL9xcp5Y07fvsDwwSBl03epqaIZ+AO1cPUB7v+HCkdiD0o
5MqQlxyZbeTk2kQLDNCeQgVBEtbiC7c2dBYXjgX3j392PpV60aChwVlax/yZPc3/JajohttbLkdW
lE6GYNDbf3Fo7ncLDgauLCV3KzkQf1+P8mrYuDLqezZQ6dvha2PWYyjJrO80ZQTQbwmNw/Q8VqTq
E4YKJ6gFvC0Q98g2b71WKWFbaB70xQFVAI1h5PGA3WHWlZ0FH82WcEbicleCRe84u0n2vtdCYiBb
iKTvcNP87Wv/egWKJBrNMkWsQrRWGRpww+rykJot6xcImB3dDTCrw61lUBinAJwZ/hzjaGW7ilei
42VhyCsgzS6+4w2plD0FZpcBXnfSeKVydHR6FwERS9ReF3bizXktiWuxBsQvwK4jK2dzetOim5X5
BvdG/RROWnoePbUSw07b3oogSImZVLNmusWBia99so8qgdpe07qfpvkswFrmXcSIsOyO3ht0NGA7
AxTP3vQckJ1C5UxLE5ckXAuR8xOm8mQFTW8TwiZ/xGJvZ4c3bMphlzkVm3uI/qUEU+jg4c2bTI0Q
9r0DL+ROa7tfkXrYhrYAS2iTWZudUkArzi7jDTbSm4IxCWRx/todVf1/iUxYyRAeFrPyCNTMwwpa
9j8jtXY8Zgfjc3xi9VnWqpE+smZdAWcfnOUAu+EsJ/ixjXh5FDfeelPULdYtR5SXZJNo+26brDYt
zGuSDeUCEvUW4zzIZx0UpFuoQgyvMcGkNc2ffOjByfJlZKLva78M+28ONeSODfNJrravxyiIorwn
A7T56VefwfMiKCGhGLX269hCn179qzkAbP0wWq/pizj/6vCAwhKt84bAhTOiCBvt+0lev8D3kpIu
t5tyCy2Gz7kAi+hZRpohOs09HFHSOMMTG/JHgS4pvN9s4ukIbEvkK8ICsyOkqM9uNylt4+SUw0V2
TUoSmXyQJHdd9xsSAW7dSybhN6V7RmQeAhqF3Aa1kGD4jOU/5lXv4D9DehJVKtJyKnup0KL+X3RU
1dIM08cOJLd4sEpulxgFLa5xpS58e9RbqJhdoB07MnHFegCjo3VU8Ugt+R0DKGHiXjbGSGjEBPe4
qLMUs1HoNPl1neSNwa1uPjqro4q90C+cOwVE0E7RjH8AD/rRpyIl4pRWk6Su4+zj7dUPFUgrg6OY
DNO4nyWWhwdSG1NzyCfqmGuCiWkL+vfUc5lqrL7lqBcIIlqPwBedJ54qk7263Sf0LEUMr8sZaWR6
sAvalvrJ+QufNsZfzwG094xKZRa3RecG3y2ZJS3UPLDtlXezROmzsQRLQkxa3YgNUF6r5oYoCcs0
XbmE9GBP8Wp/P6DRikmrfytGOO1kFi6g3h7RBeAHVbfADGxIm3Rsl1TjJ+dYMy/AyUkNi3ex9Pbl
FeWa9AF1MrGwO2R/OSxcaaEDmNRKwOfBkZVYBZFerfvsmicU0PWKi7bi9qM3OOMh4MaUYExw6DFh
N718cZaNU6pavQuOeHqIZAnuji9sB7syBIphNoGyie/RJk9+uZnB0hL3AfHLW8MFp3BnMVM9dbiP
F+CYunNtE5qhKlQx6dOLtJRuD8n2EdfuaiE4h7QdzreMRbLgyFU5D/cnWlA35b89aSvQid/teXRW
GlCNrgGzsskRDXkS+KwhkdqisP/uZpJ8mvfBcj4ECIPtNN/i5wzJsJjAYX5UwMQGe39Mywt7P9SA
PchFyPL8qrNln1or5Pcl3fPY85L6Zy7oIthR8Txk837DvWHSk29800KRJlVy0pA+a+OYbIT0OrS4
jTrt4PQz9589QH/qiLa3D9MzAdqpVqjV8tcCvzFtcbgu03aZUNQGlMyORsqy4oNPKJBLBgObQ2ZQ
WlbNxzRdIBGCVhjir5B3WE5Z/H6Xa8qzg0WUOSJoCLV1vIWu609gE142j9eChzTpwgq+PuIvPxB+
ZY2PFQ+AwI5xjbhKXpQ+PPC80K+ytHwQ+Qj6ls+qpHtzC21KEx28NpDNM6pVG08SJPE5KBTDifdL
Ezns+UHm9IwPvcfTEhEty6RgmkHzE3jtAsbsQU/lNlr5NUSw7Ca0NCNNBXRsoNGS9pb6Vlg+gKox
WTFRA/tCY7ZbdmAz9YEij4a3HAkLniuZVIoWm7YN17tMwFkfFVPao/4gBphAgtpdsG+dU8aFEmYZ
5K6O8WZT1zl0SgSEiyQ5A5Eutk7qn1I9OHzR7jm7LvBXz4PA3XosyONE3DRMdtFNiYhabvEOvYva
l1RDN86oN4NO+Ut9+C0wLcZCsvErB//AXRnFmpZ6Y5t3L0Wik/HfDQjZZi5JxyIQ5xdef6Q9mPWH
EMBVKOlxy/GDScJwswUIXUldjVyCvwSrjDS+ein1iASkYExnPhebxTcTvtCrWNvEkgu9q0q29ZS+
45HGxcqcFWeId6LY/kVMhYDnSCddEZdOHR/Tm1ssRCGDqZPlUZLUqvyaeDWVwlA+wmxPyFq4fYVx
Cx0FSsluLlrV6rl+hKNkmtKRz+VzoeZfuCul5fIubz6z+vpJrkRmtdmCJ/hbv2EPGP/jHgnwzFqz
2S1/idlD9ufMhLRdjgIdJrTNQl24VDcFZ/DtMIN+Vu9y4JgNF3FsiPl+q9CCiBkDz5/yX3bL8Xyn
xXnuedJutrabsHKedh9YSW3VGWnMEZi7Ne4lrzBo/B+IO8yjpuxVzXXGQWZHprTr2/uRtVOwHqMf
S9/irlMv78Nba5OvOPdTR5yh75vN8llqEnHPdaKPYj1fymOUpIVYWpAHsNtEn6WmuSSmxu825MwE
q8CW+KaAjeK28GNvF2icpZFTNJ8NNeKdmu2vdLENv8sIeulFTaO4y7WGoilaEvBaoqGnUVUraNEp
GynaxtjC+DE6NyQra1IIn5cZgEmc178BwQImiPr7DhAUiqZ2KZf4Dl9y4QtKYyt8rtOQ7s3KfmGv
m3WR3UGJvOblrMUIrjMw4EalzOUNVYff6zIorvWD0KK4p4/DqOYsZJuAcTcXRrYsj5nJCF5eaVCh
/rM5kBq40+zPFnrnNjku/YWcqYNEcK381qBo/0x2FVj06UvumUeS04A9DwB/8i1chcSp5QlY8VRN
UMBTOYfH2Oban5CqiwDYcZS/CafqQCdlVcMSs9hOdhSPNkmF2bnVSyN0ZP3AL2nkzXqpsPT4/kWl
VH9/tsLidyotZomQ8ixfDDhoJRkbmdMA7W1rlsMm+fOMGoYFCS0zvBivHgWy8Vj5Ag85+t4DmHmm
qvXBqFAscR3uvt+V5kF4VzJvaDjFmmsaCNpeovccShe5JArVWJ/B+p1j7FqLI/0RwabBpaHt28Tu
nZhnS9FCqP+X3U9VA7lAxv03oAilnMgdrCFNY25La8CprpnBEqCz/BLwSKVbmQ6eceIkrCUV2Mx5
QCYBa2BWGB6dD9doVdazRPaA/tXL1lHz0F2H4GjTm/bSqzDzYjAdPJDv9BtEUcfdVLXEufbCv0S0
CfegL2nBalOGdhbXhmt03EFEtoMcfMGhWAZK8P9OviMTDWdkGaq57o/KR/h1G37m4izevewkp0Vd
Tq59bD0i1uvnYRX8R5YG4rPaF1Gyc+X84WBjt+VkAquGfzl3rRChb4/csDFmEZbAJdV30q7N4KaL
j+r/suXHHYaNfZLMNSHclcbef1C3vVmd/94RJwdxRj/f0VYZkBzFCaHARKyLZrG4Z4Aj1Qr1CMXE
jlIjjp6pwK6JCrE1Jw/xWlMVjn5luTNfri8i8f9eGektQ9zVo9nkeIajSGsSEBzB3iXN6faoDoC9
U1a3VoqxJZ3u9dJcOts8nSo8FNOiXk1c299MEninnS1gpULz6cAhgm+QuVrlXqoZQ0GVPnlw9Zhb
IcLOfS6c0xd2lQIQh8fVjbTIL3b7ku+gH01APfZ4hEKGobeBAyNM7nH+xmVI/ohCFCqEoiqxNQUp
da4vTN4rAfou2ZlQifHiDw2KS2F/C/Y7cUd7jjU5X8GRPQuabAfLvmr80uXdD4y/USUqZZ3ys8Fw
EU1/9SddiW27HyajqPoYJ4nKWgRktiCZmkuPkrNyX/2KQfDBUhaM0PxKcL8P/L4pXk79BEstemSD
p0MDrDhi70mUWTY8iu/QpyqaTZbtJujOTJqq4GqwrS5sU2euHSHxQmHct80Fs60ukMxiynt5TUkh
1WbyNsmMNSiYrc9ttd2OoSP1bsDu21bLjbF/sbij1zw4oa4orDd4IiXRGSRuu2rFpgawwtvjpqLy
LlYs2k8vt8KecUsYSVDud6Thz+LUwpaCAMPLvlfDY7s5udzU49gslqmEEXgitVYxX4v+cOMMRwvu
5IYY4OyS0kBFaqL0wDcDTT5aMn4UcMO4uXjegb1N6DFSBwwzZzaH9hu+y62tkEyzSdztmUCAlauv
FPr849i08T+3pDo4iuumRy0Clcijfw8JTcBCSF88f0igW8umm2nf6OeAbNA7vxemiUhThvTexeeb
4CgvY0rPqqJ8IdmKFBGu2IwVy6xgQQdP2By82h/OJObU/F485h4yatVKRQR3pmdXG57zMWfx6iXa
9BOdU2js3jJ2yhBpxiIal2xppx+KkxPZtbtF+ePtN9Agx1nC1fEkPPYzhIdHIHq5ZzSvla0f5muI
p5XFkUkPRr5RgvBBodsWNGIARyrCINTQrxSEUI+WcoP+/2zcSBEQ20XH6KI9zpua7HmbSyg8hrSn
SUA8HXvspyVjKuDWCSt7Dk2EGE9jKNf61GjWvrqOXgwWWbPfZePnh0TCmy/s/fdx9NJ47Pe+cc5R
xGbDf7eI3ZAf77ZXeeDHqkhwzb7BfOqmvd8vwzFCXOa+k1ngwIe9/+DCAR+OTpzPHUKUxA9XvFII
KpxiAVbsCMBJxbgDRqQw8+fRIQOYthfHGTV3LNFVL7hgMov4HZECc4b/wwo8YTgmvMxHQWgEYkqQ
yQWPGDcGo6hLAopiXIpgCij5MKASoK/2VrCiGX1/Cn78DQ5ew1SsMr8GbGDRRcuIF4o7v4tCdLXs
4V6halvP0bx+b5S/M2nWJVYMB7NhkTMzIULBKvBiiP7janb5fithjYzyfdFFh7IAtqimIHwymfxT
CQynv6Uuz5vTu9GOD5jmHxQ1j3+Z22PXDAKo5XyT8F2UE44ScrdxSQcPb7pxdeQ/zCYmtbFaFiWz
AzRDrv49RtVRuMyZm8Zd84E9tZoBttK/w6Xk0ydXRbVzGr/hBrqW4w+c834LynR6nlfzhsm41ZJI
buy1WEztenS/nCM+SzpX6KuRKY53mOA+vg6EXmGOofU1GZmglc/pBz1B/npdk60Czeeh52HaV7Q1
AGC0BY3UgDvLMlZcpwHkSYtwspCHQiiz5nlAES9+Mn6uhYxOtO/CQ6un4rFEfPdM5x0RWgn9Zax+
yQSK7YygQqbzeoCOh8z61TSBcnguFIykwlrHIY4VIueuueQZKYWdZ74aDo3rr5/6pkOH5y5cnBDC
obZbmWmjx5haUNlSZ+I2p5e+U64Jn4rmz6HGpc4bCuvejgoSPX0jqfp2u+XXd28fzYOoAbT/rYbh
IWqv+zMNX3lCs1z3fDVaa70M9WeFNaS13mB9Em9tBbWbW9ZICwMSzvT9tJFxPL2rSday0eqJDRx0
OlQTCNJnlUAV4WIFZsbHIMPuR+9GqY07HHkVRxFJUPVCapYomSLalF0IZunNjlwB1GWQ/rEIC7X1
xSDMnvvm4eiyMrqzNE9gT4gae2axYg4Yl3/UQdMtlQThK3pkELvXKPPcI9j9DRvjRjxelntnuN57
U1RCtn/olahoIBsb+zOTK2KMoj/5ToSMXg/bpYHz3c3ngnDObIYplHttFv8q7IJ1KQ8XQdR389Mf
CyRqD4kN8z8utrxkC/oOAnaMt50EcccsemkwW03Es5bclvK9rXQdsRxLnVPJ/4J5xjBJr9uL3jTW
mksqEpkD/7MORGZqeA4nQhT4HA/VC3gc6DZ85XABKx9Ygq/I61NrPtvBDjZpVP4aV3SQqv9B8T7/
ULvKjPOOrjFu8tXxwlOytG5EYBbN7EezOQQwmsqPb34EZ7+cLDqqKeLskf8OyM+7C9B1836bZqhR
P18g4jxytpBkM7Myhzv8oiAfD/moTOgfSDX/ox2WN6/wyD+VA3wcG+ATPNSlUxb/jE42HBs9g8nw
ZqHBrJ+jJnK5IRM2NpWjbaqg7+EWRBgCeIHETXtWOHZh/c6qoTpaj3+kNv7dtSW41/MeY58e91nx
yr+03wYfnR+5lsX9/Wn87SZF7LW1ixvpopFNBPx0LCN220VcAE4icpsdVLtOLZBvWKsd8m63AF/Z
9Oo51ErGKpHJAHjQluVYU+dW9tHEoaCtpVhc8i9jOMP6w5uW1FIoyKWpUYuJeyuXKiOFR8jTy81q
t8r1zKBDrZhK0jRUnWSQ1CKazhoLJH9wL9AIwCjLZI+Nvn0Bh+SRD/yI5yntrmsZte9X9ahGkAnm
6fEMkEAlNBRbhHeEJ0egerMbO+CdRT/jY9kYsy7PMIFPdJs/pSCNp1VYuCOSJokPorNyZSLzJkI4
QwUoZp/irTpuTl8M8MddwwfRx1CdpHzF0ncldR1wzi4hunXsOSxivfTfoMBKxrwhLOZFKsqiaBWn
6mc5OdcOwJo/4yqIY63nCFJGp+z2CVQ49mwsD2KAJk/pkW1Lvfl2pKParHh+BFOSFPY/yoH0v/Q+
qan/pv/xhNI1iwBb6jb8Go/CkM/MvaDP6XpvkH2Iwrb+1lWxY4wIobimtBFIFIFn9rLoYKKaHv71
lH2vO6RMbxOhB5QyaSX2SZNyZ/iHStDkbAX5ucV5Ndf6wlX2Z6Vpn1t39PHocMI3DqveiAbyrr1C
AbiRUY6WEuZqizwnnQCWByAoLS6SlcW5NRaenNibbYjbq/yNZaAJNang9wcsXny7izyAVcynIMrk
nmRGFCy9VBj9bu212yNIQ2fAyw8Bktf1KRVH/Zk+Un5yU7IW7rA77TAX/XXdSQqm+eAjBOAloCi5
1zYLmyVVc/+Rcye79Ts/SaWZ5DJlSS2K59UcoWJYFzZwlHzGlyczrzIDa2iio4Er7XRwtW7gX/CJ
BdDYm/wqnwChRYgQoVNLvCnLltKfcseqsC7YjJ6k8rig90zVozW+fd4eoTxOAlUKG1wZIiXHiI8a
9IyrzCBxKCj1kEl5PNf3nZdcmA0F9VVe7yunjRny/sRwO+uhU+N6ZgtNwQsFkJduZc4Ddm2gwlbf
AnJhECeQXlzN4LiSf3fUDaWQ0H9bN+m9XoZlR+VWG883sPuN93CrnBvktacJlAnQz/AYB0yPxOTs
z2PlHCf2IM/6/msGk88d46oENTOr/9e4XFkYI8pyBBjVsQoJFg5GqINDzHdv3iAGp91KSxR0iB4s
U3VVWVdr2Os/vlOKBVj/Jt4XUd615G7pH+qFpc15bM8n6A9PP5ID3xnamaYCLEVt3Fg9MUuHE3C3
fcCLZ4qv/f1rJ2eg/nCPBwb+mBuiDwNnO7GmpmeWff3pPdkb2wQwWHjiUTq9Zk/ysMDBAwZty5YP
MH5WcUR0G8CAgGJkUhfPRYuKhzgq02ItJrHWJp9+eaP1rBf4xwF+3QeMLkL864CJC6vm6iK3494M
nXLCKr+hMX9bDkh6oKhJXnjvU/MZ4c2cQRrDgDj/PhkMfKOHG83EhN4OOa1iYcSun05qHIHAaWP8
JZPDU0A2yMJd6Rz8gaslpgvlA70yVU43ET6GiU6MqKjhlrpjb4jzadrRQGyYi6Nl9Zp3boYXlOr5
zXLNyk8CIMCndWV5PaIqrFVhESo0jWt3Xhet9Gt4BaymZ7XLDvK+90EUBgMnQCIWeW3VfdZujKJf
mJWJCUnqQ85nSiXQckKorzWGqd+mN482il938S2cFf7YzuGdg5c=
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
