// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Nov 19 04:43:41 2025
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
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    web,
    addrb,
    dinb,
    doutb);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [10:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [0:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [10:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;

  wire [10:0]addra;
  wire [10:0]addrb;
  wire clka;
  wire clkb;
  wire [31:0]dina;
  wire [31:0]dinb;
  wire [31:0]douta;
  wire [31:0]doutb;
  wire ena;
  wire [0:0]wea;
  wire [0:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [10:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [10:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "11" *) 
  (* C_ADDRB_WIDTH = "11" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "2" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     10.698 mW" *) 
  (* C_FAMILY = "spartan7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "1" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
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
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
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
       (.addra(addra),
        .addrb(addrb),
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
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[10:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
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
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[10:0]),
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
        .s_axi_wstrb(1'b0),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 48160)
`pragma protect data_block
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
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
