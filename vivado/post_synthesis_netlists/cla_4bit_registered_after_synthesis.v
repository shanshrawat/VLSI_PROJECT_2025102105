// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Sat Nov 14 00:24:21 2026
// Host        : LAPTOP-496RFLPQ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim out_adders/cla_4bit_registered_after_synthesis.v
// Design      : cla_4bit_registered
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
module cla_4bit_registered
   (clock,
    number_a,
    number_b,
    carry_in,
    sum,
    carry_out);
  input clock;
  input [3:0]number_a;
  input [3:0]number_b;
  input carry_in;
  output [3:0]sum;
  output carry_out;

  wire [3:0]a_saved;
  wire [3:0]b_saved;
  wire carry_in;
  wire carry_in_IBUF;
  wire carry_in_saved;
  wire carry_out;
  wire carry_out_OBUF;
  wire carry_out_now;
  wire clock;
  wire clock_IBUF;
  wire clock_IBUF_BUFG;
  wire [3:0]number_a;
  wire [3:0]number_a_IBUF;
  wire [3:0]number_b;
  wire [3:0]number_b_IBUF;
  wire [3:0]sum;
  wire \sum[3]_i_2_n_0 ;
  wire \sum[3]_i_3_n_0 ;
  wire [3:0]sum_OBUF;
  wire [3:0]sum_now;

  FDRE \a_saved_reg[0] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(number_a_IBUF[0]),
        .Q(a_saved[0]),
        .R(1'b0));
  FDRE \a_saved_reg[1] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(number_a_IBUF[1]),
        .Q(a_saved[1]),
        .R(1'b0));
  FDRE \a_saved_reg[2] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(number_a_IBUF[2]),
        .Q(a_saved[2]),
        .R(1'b0));
  FDRE \a_saved_reg[3] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(number_a_IBUF[3]),
        .Q(a_saved[3]),
        .R(1'b0));
  FDRE \b_saved_reg[0] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(number_b_IBUF[0]),
        .Q(b_saved[0]),
        .R(1'b0));
  FDRE \b_saved_reg[1] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(number_b_IBUF[1]),
        .Q(b_saved[1]),
        .R(1'b0));
  FDRE \b_saved_reg[2] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(number_b_IBUF[2]),
        .Q(b_saved[2]),
        .R(1'b0));
  FDRE \b_saved_reg[3] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(number_b_IBUF[3]),
        .Q(b_saved[3]),
        .R(1'b0));
  IBUF carry_in_IBUF_inst
       (.I(carry_in),
        .O(carry_in_IBUF));
  FDRE carry_in_saved_reg
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(carry_in_IBUF),
        .Q(carry_in_saved),
        .R(1'b0));
  OBUF carry_out_OBUF_inst
       (.I(carry_out_OBUF),
        .O(carry_out));
  LUT5 #(
    .INIT(32'hFEEAA880)) 
    carry_out_i_1
       (.I0(b_saved[3]),
        .I1(a_saved[2]),
        .I2(\sum[3]_i_3_n_0 ),
        .I3(b_saved[2]),
        .I4(a_saved[3]),
        .O(carry_out_now));
  FDRE carry_out_reg
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(carry_out_now),
        .Q(carry_out_OBUF),
        .R(1'b0));
  BUFG clock_IBUF_BUFG_inst
       (.I(clock_IBUF),
        .O(clock_IBUF_BUFG));
  IBUF clock_IBUF_inst
       (.I(clock),
        .O(clock_IBUF));
  IBUF \number_a_IBUF[0]_inst 
       (.I(number_a[0]),
        .O(number_a_IBUF[0]));
  IBUF \number_a_IBUF[1]_inst 
       (.I(number_a[1]),
        .O(number_a_IBUF[1]));
  IBUF \number_a_IBUF[2]_inst 
       (.I(number_a[2]),
        .O(number_a_IBUF[2]));
  IBUF \number_a_IBUF[3]_inst 
       (.I(number_a[3]),
        .O(number_a_IBUF[3]));
  IBUF \number_b_IBUF[0]_inst 
       (.I(number_b[0]),
        .O(number_b_IBUF[0]));
  IBUF \number_b_IBUF[1]_inst 
       (.I(number_b[1]),
        .O(number_b_IBUF[1]));
  IBUF \number_b_IBUF[2]_inst 
       (.I(number_b[2]),
        .O(number_b_IBUF[2]));
  IBUF \number_b_IBUF[3]_inst 
       (.I(number_b[3]),
        .O(number_b_IBUF[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \sum[0]_i_1 
       (.I0(b_saved[0]),
        .I1(a_saved[0]),
        .I2(carry_in_saved),
        .O(sum_now[0]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h99969666)) 
    \sum[1]_i_1 
       (.I0(b_saved[1]),
        .I1(a_saved[1]),
        .I2(carry_in_saved),
        .I3(a_saved[0]),
        .I4(b_saved[0]),
        .O(sum_now[1]));
  LUT4 #(
    .INIT(16'hED48)) 
    \sum[2]_i_1 
       (.I0(b_saved[2]),
        .I1(\sum[3]_i_2_n_0 ),
        .I2(a_saved[2]),
        .I3(\sum[3]_i_3_n_0 ),
        .O(sum_now[2]));
  LUT6 #(
    .INIT(64'hA5EDA548ED5A485A)) 
    \sum[3]_i_1 
       (.I0(b_saved[3]),
        .I1(\sum[3]_i_2_n_0 ),
        .I2(a_saved[3]),
        .I3(b_saved[2]),
        .I4(\sum[3]_i_3_n_0 ),
        .I5(a_saved[2]),
        .O(sum_now[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h0115577F)) 
    \sum[3]_i_2 
       (.I0(b_saved[1]),
        .I1(a_saved[0]),
        .I2(b_saved[0]),
        .I3(carry_in_saved),
        .I4(a_saved[1]),
        .O(\sum[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFEEAA880)) 
    \sum[3]_i_3 
       (.I0(b_saved[1]),
        .I1(b_saved[0]),
        .I2(a_saved[0]),
        .I3(carry_in_saved),
        .I4(a_saved[1]),
        .O(\sum[3]_i_3_n_0 ));
  OBUF \sum_OBUF[0]_inst 
       (.I(sum_OBUF[0]),
        .O(sum[0]));
  OBUF \sum_OBUF[1]_inst 
       (.I(sum_OBUF[1]),
        .O(sum[1]));
  OBUF \sum_OBUF[2]_inst 
       (.I(sum_OBUF[2]),
        .O(sum[2]));
  OBUF \sum_OBUF[3]_inst 
       (.I(sum_OBUF[3]),
        .O(sum[3]));
  FDRE \sum_reg[0] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(sum_now[0]),
        .Q(sum_OBUF[0]),
        .R(1'b0));
  FDRE \sum_reg[1] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(sum_now[1]),
        .Q(sum_OBUF[1]),
        .R(1'b0));
  FDRE \sum_reg[2] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(sum_now[2]),
        .Q(sum_OBUF[2]),
        .R(1'b0));
  FDRE \sum_reg[3] 
       (.C(clock_IBUF_BUFG),
        .CE(1'b1),
        .D(sum_now[3]),
        .Q(sum_OBUF[3]),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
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

endmodule
`endif
