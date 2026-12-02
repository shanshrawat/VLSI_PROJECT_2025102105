// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Sat Nov 14 00:22:03 2026
// Host        : LAPTOP-496RFLPQ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim out_top_cla_4bit/top_cla_4bit_after_synthesis.v
// Design      : top_cla_4bit
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module button_toggle
   (state,
    buttons_IBUF,
    CLK,
    debounce_tick);
  output state;
  input [0:0]buttons_IBUF;
  input CLK;
  input debounce_tick;

  wire CLK;
  wire [0:0]buttons_IBUF;
  wire debounce_tick;
  wire pressed_before;
  wire pressed_i_1_n_0;
  wire pressed_reg_n_0;
  wire sample_new;
  wire sample_old;
  wire state;
  wire state_i_1_n_0;
  wire sync_n_0;

  FDRE #(
    .INIT(1'b0)) 
    pressed_before_reg
       (.C(CLK),
        .CE(1'b1),
        .D(pressed_reg_n_0),
        .Q(pressed_before),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hFD80)) 
    pressed_i_1
       (.I0(debounce_tick),
        .I1(sample_new),
        .I2(sample_old),
        .I3(pressed_reg_n_0),
        .O(pressed_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    pressed_reg
       (.C(CLK),
        .CE(1'b1),
        .D(pressed_i_1_n_0),
        .Q(pressed_reg_n_0),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    sample_new_reg
       (.C(CLK),
        .CE(debounce_tick),
        .D(sync_n_0),
        .Q(sample_new),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    sample_old_reg
       (.C(CLK),
        .CE(debounce_tick),
        .D(sample_new),
        .Q(sample_old),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hB4)) 
    state_i_1
       (.I0(pressed_before),
        .I1(pressed_reg_n_0),
        .I2(state),
        .O(state_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    state_reg
       (.C(CLK),
        .CE(1'b1),
        .D(state_i_1_n_0),
        .Q(state),
        .R(1'b0));
  synchronizer__parameterized0_3 sync
       (.CLK(CLK),
        .buttons_IBUF(buttons_IBUF),
        .\signal_out_reg[0]_0 (sync_n_0));
endmodule

(* ORIG_REF_NAME = "button_toggle" *) 
module button_toggle_0
   (leds_OBUF,
    \auto_counter_reg[1] ,
    buttons_IBUF,
    CLK,
    debounce_tick,
    Q,
    state);
  output [0:0]leds_OBUF;
  output \auto_counter_reg[1] ;
  input [0:0]buttons_IBUF;
  input CLK;
  input debounce_tick;
  input [0:0]Q;
  input state;

  wire CLK;
  wire [0:0]Q;
  wire \auto_counter_reg[1] ;
  wire [0:0]buttons_IBUF;
  wire debounce_tick;
  wire [0:0]leds_OBUF;
  wire pressed_before;
  wire pressed_i_1__0_n_0;
  wire pressed_reg_n_0;
  wire sample_new_reg_n_0;
  wire sample_old_reg_n_0;
  wire state;
  wire state_i_1__0_n_0;
  wire sync_n_0;

  FDRE #(
    .INIT(1'b0)) 
    pressed_before_reg
       (.C(CLK),
        .CE(1'b1),
        .D(pressed_reg_n_0),
        .Q(pressed_before),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hFD80)) 
    pressed_i_1__0
       (.I0(debounce_tick),
        .I1(sample_new_reg_n_0),
        .I2(sample_old_reg_n_0),
        .I3(pressed_reg_n_0),
        .O(pressed_i_1__0_n_0));
  FDRE #(
    .INIT(1'b0)) 
    pressed_reg
       (.C(CLK),
        .CE(1'b1),
        .D(pressed_i_1__0_n_0),
        .Q(pressed_reg_n_0),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    sample_new_reg
       (.C(CLK),
        .CE(debounce_tick),
        .D(sync_n_0),
        .Q(sample_new_reg_n_0),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    sample_old_reg
       (.C(CLK),
        .CE(debounce_tick),
        .D(sample_new_reg_n_0),
        .Q(sample_old_reg_n_0),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB4)) 
    state_i_1__0
       (.I0(pressed_before),
        .I1(pressed_reg_n_0),
        .I2(leds_OBUF),
        .O(state_i_1__0_n_0));
  FDRE #(
    .INIT(1'b0)) 
    state_reg
       (.C(CLK),
        .CE(1'b1),
        .D(state_i_1__0_n_0),
        .Q(leds_OBUF),
        .R(1'b0));
  synchronizer__parameterized0_2 sync
       (.CLK(CLK),
        .buttons_IBUF(buttons_IBUF),
        .\signal_out_reg[0]_0 (sync_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    test_carry_i_1
       (.I0(Q),
        .I1(leds_OBUF),
        .I2(state),
        .O(\auto_counter_reg[1] ));
endmodule

(* ORIG_REF_NAME = "button_toggle" *) 
module button_toggle_1
   (leds_OBUF,
    state_reg_0,
    buttons_IBUF,
    CLK,
    debounce_tick,
    counter_next);
  output [0:0]leds_OBUF;
  output state_reg_0;
  input [0:0]buttons_IBUF;
  input CLK;
  input debounce_tick;
  input [1:0]counter_next;

  wire CLK;
  wire [0:0]buttons_IBUF;
  wire [1:0]counter_next;
  wire debounce_tick;
  wire [0:0]leds_OBUF;
  wire pressed_before;
  wire pressed_i_1__1_n_0;
  wire pressed_reg_n_0;
  wire sample_new_reg_n_0;
  wire sample_old_reg_n_0;
  wire state_i_1__1_n_0;
  wire state_reg_0;
  wire sync_n_0;

  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h35)) 
    adder_clock_i_1
       (.I0(counter_next[1]),
        .I1(counter_next[0]),
        .I2(leds_OBUF),
        .O(state_reg_0));
  FDRE #(
    .INIT(1'b0)) 
    pressed_before_reg
       (.C(CLK),
        .CE(1'b1),
        .D(pressed_reg_n_0),
        .Q(pressed_before),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hFD80)) 
    pressed_i_1__1
       (.I0(debounce_tick),
        .I1(sample_new_reg_n_0),
        .I2(sample_old_reg_n_0),
        .I3(pressed_reg_n_0),
        .O(pressed_i_1__1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    pressed_reg
       (.C(CLK),
        .CE(1'b1),
        .D(pressed_i_1__1_n_0),
        .Q(pressed_reg_n_0),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    sample_new_reg
       (.C(CLK),
        .CE(debounce_tick),
        .D(sync_n_0),
        .Q(sample_new_reg_n_0),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    sample_old_reg
       (.C(CLK),
        .CE(debounce_tick),
        .D(sample_new_reg_n_0),
        .Q(sample_old_reg_n_0),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB4)) 
    state_i_1__1
       (.I0(pressed_before),
        .I1(pressed_reg_n_0),
        .I2(leds_OBUF),
        .O(state_i_1__1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    state_reg
       (.C(CLK),
        .CE(1'b1),
        .D(state_i_1__1_n_0),
        .Q(leds_OBUF),
        .R(1'b0));
  synchronizer__parameterized0 sync
       (.CLK(CLK),
        .buttons_IBUF(buttons_IBUF),
        .\signal_out_reg[0]_0 (sync_n_0));
endmodule

module clock_divider
   (pmod_pin_OBUF,
    counter_next,
    E,
    debounce_tick,
    adder_clock_reg_0,
    CLK,
    leds_OBUF);
  output [0:0]pmod_pin_OBUF;
  output [1:0]counter_next;
  output [0:0]E;
  output debounce_tick;
  input adder_clock_reg_0;
  input CLK;
  input [0:0]leds_OBUF;

  wire CLK;
  wire [0:0]E;
  wire adder_clock_reg_0;
  wire adder_clock_reg_i_2_n_1;
  wire adder_clock_reg_i_2_n_2;
  wire adder_clock_reg_i_2_n_3;
  wire adder_clock_reg_i_3_n_0;
  wire adder_clock_reg_i_3_n_1;
  wire adder_clock_reg_i_3_n_2;
  wire adder_clock_reg_i_3_n_3;
  wire adder_clock_reg_i_4_n_0;
  wire adder_clock_reg_i_4_n_1;
  wire adder_clock_reg_i_4_n_2;
  wire adder_clock_reg_i_4_n_3;
  wire adder_clock_reg_i_5_n_0;
  wire adder_clock_reg_i_5_n_1;
  wire adder_clock_reg_i_5_n_2;
  wire adder_clock_reg_i_5_n_3;
  wire adder_clock_reg_i_6_n_0;
  wire adder_clock_reg_i_6_n_1;
  wire adder_clock_reg_i_6_n_2;
  wire adder_clock_reg_i_6_n_3;
  wire adder_clock_reg_i_7_n_0;
  wire adder_clock_reg_i_7_n_1;
  wire adder_clock_reg_i_7_n_2;
  wire adder_clock_reg_i_7_n_3;
  wire \counter[0]_i_2_n_0 ;
  wire [1:0]counter_next;
  wire [24:0]counter_reg;
  wire \counter_reg[0]_i_1_n_0 ;
  wire \counter_reg[0]_i_1_n_1 ;
  wire \counter_reg[0]_i_1_n_2 ;
  wire \counter_reg[0]_i_1_n_3 ;
  wire \counter_reg[0]_i_1_n_4 ;
  wire \counter_reg[0]_i_1_n_5 ;
  wire \counter_reg[0]_i_1_n_6 ;
  wire \counter_reg[0]_i_1_n_7 ;
  wire \counter_reg[12]_i_1_n_0 ;
  wire \counter_reg[12]_i_1_n_1 ;
  wire \counter_reg[12]_i_1_n_2 ;
  wire \counter_reg[12]_i_1_n_3 ;
  wire \counter_reg[12]_i_1_n_4 ;
  wire \counter_reg[12]_i_1_n_5 ;
  wire \counter_reg[12]_i_1_n_6 ;
  wire \counter_reg[12]_i_1_n_7 ;
  wire \counter_reg[16]_i_1_n_0 ;
  wire \counter_reg[16]_i_1_n_1 ;
  wire \counter_reg[16]_i_1_n_2 ;
  wire \counter_reg[16]_i_1_n_3 ;
  wire \counter_reg[16]_i_1_n_4 ;
  wire \counter_reg[16]_i_1_n_5 ;
  wire \counter_reg[16]_i_1_n_6 ;
  wire \counter_reg[16]_i_1_n_7 ;
  wire \counter_reg[20]_i_1_n_0 ;
  wire \counter_reg[20]_i_1_n_1 ;
  wire \counter_reg[20]_i_1_n_2 ;
  wire \counter_reg[20]_i_1_n_3 ;
  wire \counter_reg[20]_i_1_n_4 ;
  wire \counter_reg[20]_i_1_n_5 ;
  wire \counter_reg[20]_i_1_n_6 ;
  wire \counter_reg[20]_i_1_n_7 ;
  wire \counter_reg[24]_i_1_n_7 ;
  wire \counter_reg[4]_i_1_n_0 ;
  wire \counter_reg[4]_i_1_n_1 ;
  wire \counter_reg[4]_i_1_n_2 ;
  wire \counter_reg[4]_i_1_n_3 ;
  wire \counter_reg[4]_i_1_n_4 ;
  wire \counter_reg[4]_i_1_n_5 ;
  wire \counter_reg[4]_i_1_n_6 ;
  wire \counter_reg[4]_i_1_n_7 ;
  wire \counter_reg[8]_i_1_n_0 ;
  wire \counter_reg[8]_i_1_n_1 ;
  wire \counter_reg[8]_i_1_n_2 ;
  wire \counter_reg[8]_i_1_n_3 ;
  wire \counter_reg[8]_i_1_n_4 ;
  wire \counter_reg[8]_i_1_n_5 ;
  wire \counter_reg[8]_i_1_n_6 ;
  wire \counter_reg[8]_i_1_n_7 ;
  wire debounce_tick;
  wire [0:0]leds_OBUF;
  wire [0:0]pmod_pin_OBUF;
  wire sample_new_i_2_n_0;
  wire sample_new_i_3_n_0;
  wire sample_new_i_4_n_0;
  wire sample_new_i_5_n_0;
  wire \sum[3]_i_3_n_0 ;
  wire \sum[3]_i_4_n_0 ;
  wire \sum[3]_i_5_n_0 ;
  wire [3:3]NLW_adder_clock_reg_i_2_CO_UNCONNECTED;
  wire [2:0]NLW_adder_clock_reg_i_2_O_UNCONNECTED;
  wire [3:1]NLW_adder_clock_reg_i_3_O_UNCONNECTED;
  wire [3:0]NLW_adder_clock_reg_i_4_O_UNCONNECTED;
  wire [3:0]NLW_adder_clock_reg_i_5_O_UNCONNECTED;
  wire [3:0]NLW_adder_clock_reg_i_6_O_UNCONNECTED;
  wire [3:0]NLW_adder_clock_reg_i_7_O_UNCONNECTED;
  wire [3:0]\NLW_counter_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_counter_reg[24]_i_1_O_UNCONNECTED ;

  FDRE #(
    .INIT(1'b0)) 
    adder_clock_reg
       (.C(CLK),
        .CE(1'b1),
        .D(adder_clock_reg_0),
        .Q(pmod_pin_OBUF),
        .R(1'b0));
  CARRY4 adder_clock_reg_i_2
       (.CI(adder_clock_reg_i_4_n_0),
        .CO({NLW_adder_clock_reg_i_2_CO_UNCONNECTED[3],adder_clock_reg_i_2_n_1,adder_clock_reg_i_2_n_2,adder_clock_reg_i_2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({counter_next[1],NLW_adder_clock_reg_i_2_O_UNCONNECTED[2:0]}),
        .S(counter_reg[24:21]));
  CARRY4 adder_clock_reg_i_3
       (.CI(adder_clock_reg_i_5_n_0),
        .CO({adder_clock_reg_i_3_n_0,adder_clock_reg_i_3_n_1,adder_clock_reg_i_3_n_2,adder_clock_reg_i_3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_adder_clock_reg_i_3_O_UNCONNECTED[3:1],counter_next[0]}),
        .S(counter_reg[8:5]));
  CARRY4 adder_clock_reg_i_4
       (.CI(adder_clock_reg_i_6_n_0),
        .CO({adder_clock_reg_i_4_n_0,adder_clock_reg_i_4_n_1,adder_clock_reg_i_4_n_2,adder_clock_reg_i_4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_adder_clock_reg_i_4_O_UNCONNECTED[3:0]),
        .S(counter_reg[20:17]));
  CARRY4 adder_clock_reg_i_5
       (.CI(1'b0),
        .CO({adder_clock_reg_i_5_n_0,adder_clock_reg_i_5_n_1,adder_clock_reg_i_5_n_2,adder_clock_reg_i_5_n_3}),
        .CYINIT(counter_reg[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_adder_clock_reg_i_5_O_UNCONNECTED[3:0]),
        .S(counter_reg[4:1]));
  CARRY4 adder_clock_reg_i_6
       (.CI(adder_clock_reg_i_7_n_0),
        .CO({adder_clock_reg_i_6_n_0,adder_clock_reg_i_6_n_1,adder_clock_reg_i_6_n_2,adder_clock_reg_i_6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_adder_clock_reg_i_6_O_UNCONNECTED[3:0]),
        .S(counter_reg[16:13]));
  CARRY4 adder_clock_reg_i_7
       (.CI(adder_clock_reg_i_3_n_0),
        .CO({adder_clock_reg_i_7_n_0,adder_clock_reg_i_7_n_1,adder_clock_reg_i_7_n_2,adder_clock_reg_i_7_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_adder_clock_reg_i_7_O_UNCONNECTED[3:0]),
        .S(counter_reg[12:9]));
  LUT1 #(
    .INIT(2'h1)) 
    \counter[0]_i_2 
       (.I0(counter_reg[0]),
        .O(\counter[0]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[0]_i_1_n_7 ),
        .Q(counter_reg[0]),
        .R(1'b0));
  CARRY4 \counter_reg[0]_i_1 
       (.CI(1'b0),
        .CO({\counter_reg[0]_i_1_n_0 ,\counter_reg[0]_i_1_n_1 ,\counter_reg[0]_i_1_n_2 ,\counter_reg[0]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\counter_reg[0]_i_1_n_4 ,\counter_reg[0]_i_1_n_5 ,\counter_reg[0]_i_1_n_6 ,\counter_reg[0]_i_1_n_7 }),
        .S({counter_reg[3:1],\counter[0]_i_2_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[10] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[8]_i_1_n_5 ),
        .Q(counter_reg[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[11] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[8]_i_1_n_4 ),
        .Q(counter_reg[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[12] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[12]_i_1_n_7 ),
        .Q(counter_reg[12]),
        .R(1'b0));
  CARRY4 \counter_reg[12]_i_1 
       (.CI(\counter_reg[8]_i_1_n_0 ),
        .CO({\counter_reg[12]_i_1_n_0 ,\counter_reg[12]_i_1_n_1 ,\counter_reg[12]_i_1_n_2 ,\counter_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[12]_i_1_n_4 ,\counter_reg[12]_i_1_n_5 ,\counter_reg[12]_i_1_n_6 ,\counter_reg[12]_i_1_n_7 }),
        .S(counter_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[13] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[12]_i_1_n_6 ),
        .Q(counter_reg[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[14] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[12]_i_1_n_5 ),
        .Q(counter_reg[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[15] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[12]_i_1_n_4 ),
        .Q(counter_reg[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[16] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[16]_i_1_n_7 ),
        .Q(counter_reg[16]),
        .R(1'b0));
  CARRY4 \counter_reg[16]_i_1 
       (.CI(\counter_reg[12]_i_1_n_0 ),
        .CO({\counter_reg[16]_i_1_n_0 ,\counter_reg[16]_i_1_n_1 ,\counter_reg[16]_i_1_n_2 ,\counter_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[16]_i_1_n_4 ,\counter_reg[16]_i_1_n_5 ,\counter_reg[16]_i_1_n_6 ,\counter_reg[16]_i_1_n_7 }),
        .S(counter_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[17] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[16]_i_1_n_6 ),
        .Q(counter_reg[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[18] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[16]_i_1_n_5 ),
        .Q(counter_reg[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[19] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[16]_i_1_n_4 ),
        .Q(counter_reg[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[0]_i_1_n_6 ),
        .Q(counter_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[20] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[20]_i_1_n_7 ),
        .Q(counter_reg[20]),
        .R(1'b0));
  CARRY4 \counter_reg[20]_i_1 
       (.CI(\counter_reg[16]_i_1_n_0 ),
        .CO({\counter_reg[20]_i_1_n_0 ,\counter_reg[20]_i_1_n_1 ,\counter_reg[20]_i_1_n_2 ,\counter_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[20]_i_1_n_4 ,\counter_reg[20]_i_1_n_5 ,\counter_reg[20]_i_1_n_6 ,\counter_reg[20]_i_1_n_7 }),
        .S(counter_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[21] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[20]_i_1_n_6 ),
        .Q(counter_reg[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[22] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[20]_i_1_n_5 ),
        .Q(counter_reg[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[23] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[20]_i_1_n_4 ),
        .Q(counter_reg[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[24] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[24]_i_1_n_7 ),
        .Q(counter_reg[24]),
        .R(1'b0));
  CARRY4 \counter_reg[24]_i_1 
       (.CI(\counter_reg[20]_i_1_n_0 ),
        .CO(\NLW_counter_reg[24]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_counter_reg[24]_i_1_O_UNCONNECTED [3:1],\counter_reg[24]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,counter_reg[24]}));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[0]_i_1_n_5 ),
        .Q(counter_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[0]_i_1_n_4 ),
        .Q(counter_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[4]_i_1_n_7 ),
        .Q(counter_reg[4]),
        .R(1'b0));
  CARRY4 \counter_reg[4]_i_1 
       (.CI(\counter_reg[0]_i_1_n_0 ),
        .CO({\counter_reg[4]_i_1_n_0 ,\counter_reg[4]_i_1_n_1 ,\counter_reg[4]_i_1_n_2 ,\counter_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[4]_i_1_n_4 ,\counter_reg[4]_i_1_n_5 ,\counter_reg[4]_i_1_n_6 ,\counter_reg[4]_i_1_n_7 }),
        .S(counter_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[4]_i_1_n_6 ),
        .Q(counter_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[4]_i_1_n_5 ),
        .Q(counter_reg[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[4]_i_1_n_4 ),
        .Q(counter_reg[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[8] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[8]_i_1_n_7 ),
        .Q(counter_reg[8]),
        .R(1'b0));
  CARRY4 \counter_reg[8]_i_1 
       (.CI(\counter_reg[4]_i_1_n_0 ),
        .CO({\counter_reg[8]_i_1_n_0 ,\counter_reg[8]_i_1_n_1 ,\counter_reg[8]_i_1_n_2 ,\counter_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[8]_i_1_n_4 ,\counter_reg[8]_i_1_n_5 ,\counter_reg[8]_i_1_n_6 ,\counter_reg[8]_i_1_n_7 }),
        .S(counter_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg[9] 
       (.C(CLK),
        .CE(1'b1),
        .D(\counter_reg[8]_i_1_n_6 ),
        .Q(counter_reg[9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00000010)) 
    sample_new_i_1
       (.I0(sample_new_i_2_n_0),
        .I1(sample_new_i_3_n_0),
        .I2(sample_new_i_4_n_0),
        .I3(\sum[3]_i_5_n_0 ),
        .I4(sample_new_i_5_n_0),
        .O(debounce_tick));
  LUT4 #(
    .INIT(16'h7FFF)) 
    sample_new_i_2
       (.I0(counter_reg[6]),
        .I1(counter_reg[10]),
        .I2(counter_reg[18]),
        .I3(counter_reg[9]),
        .O(sample_new_i_2_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    sample_new_i_3
       (.I0(counter_reg[12]),
        .I1(counter_reg[14]),
        .I2(counter_reg[19]),
        .I3(counter_reg[11]),
        .O(sample_new_i_3_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    sample_new_i_4
       (.I0(counter_reg[15]),
        .I1(counter_reg[8]),
        .I2(counter_reg[7]),
        .I3(counter_reg[17]),
        .O(sample_new_i_4_n_0));
  LUT3 #(
    .INIT(8'h7F)) 
    sample_new_i_5
       (.I0(counter_reg[16]),
        .I1(counter_reg[13]),
        .I2(counter_reg[5]),
        .O(sample_new_i_5_n_0));
  LUT5 #(
    .INIT(32'h0000F808)) 
    \sum[3]_i_1 
       (.I0(\sum[3]_i_3_n_0 ),
        .I1(\sum[3]_i_4_n_0 ),
        .I2(leds_OBUF),
        .I3(counter_reg[5]),
        .I4(\sum[3]_i_5_n_0 ),
        .O(E));
  LUT6 #(
    .INIT(64'h0000000080000000)) 
    \sum[3]_i_3 
       (.I0(counter_reg[21]),
        .I1(counter_reg[24]),
        .I2(counter_reg[22]),
        .I3(counter_reg[20]),
        .I4(counter_reg[23]),
        .I5(sample_new_i_5_n_0),
        .O(\sum[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000008000)) 
    \sum[3]_i_4 
       (.I0(counter_reg[17]),
        .I1(counter_reg[7]),
        .I2(counter_reg[8]),
        .I3(counter_reg[15]),
        .I4(sample_new_i_3_n_0),
        .I5(sample_new_i_2_n_0),
        .O(\sum[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \sum[3]_i_5 
       (.I0(counter_reg[0]),
        .I1(counter_reg[1]),
        .I2(counter_reg[2]),
        .I3(counter_reg[3]),
        .I4(counter_reg[4]),
        .O(\sum[3]_i_5_n_0 ));
endmodule

module synchronizer
   (Q,
    D,
    CLK);
  output [7:0]Q;
  input [7:0]D;
  input CLK;

  wire CLK;
  wire [7:0]D;
  wire [7:0]Q;
  wire [7:0]middle;

  FDRE #(
    .INIT(1'b0)) 
    \middle_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[0]),
        .Q(middle[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \middle_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[1]),
        .Q(middle[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \middle_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[2]),
        .Q(middle[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \middle_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[3]),
        .Q(middle[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \middle_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[4]),
        .Q(middle[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \middle_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[5]),
        .Q(middle[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \middle_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[6]),
        .Q(middle[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \middle_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[7]),
        .Q(middle[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_out_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(middle[0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_out_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(middle[1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_out_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(middle[2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_out_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(middle[3]),
        .Q(Q[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_out_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .D(middle[4]),
        .Q(Q[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_out_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .D(middle[5]),
        .Q(Q[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_out_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .D(middle[6]),
        .Q(Q[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_out_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .D(middle[7]),
        .Q(Q[7]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "synchronizer" *) 
module synchronizer__parameterized0
   (\signal_out_reg[0]_0 ,
    buttons_IBUF,
    CLK);
  output \signal_out_reg[0]_0 ;
  input [0:0]buttons_IBUF;
  input CLK;

  wire CLK;
  wire [0:0]buttons_IBUF;
  wire \middle_reg_n_0_[0] ;
  wire \signal_out_reg[0]_0 ;

  FDRE #(
    .INIT(1'b0)) 
    \middle_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(buttons_IBUF),
        .Q(\middle_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_out_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(\middle_reg_n_0_[0] ),
        .Q(\signal_out_reg[0]_0 ),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "synchronizer" *) 
module synchronizer__parameterized0_2
   (\signal_out_reg[0]_0 ,
    buttons_IBUF,
    CLK);
  output \signal_out_reg[0]_0 ;
  input [0:0]buttons_IBUF;
  input CLK;

  wire CLK;
  wire [0:0]buttons_IBUF;
  wire \middle_reg_n_0_[0] ;
  wire \signal_out_reg[0]_0 ;

  FDRE #(
    .INIT(1'b0)) 
    \middle_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(buttons_IBUF),
        .Q(\middle_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_out_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(\middle_reg_n_0_[0] ),
        .Q(\signal_out_reg[0]_0 ),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "synchronizer" *) 
module synchronizer__parameterized0_3
   (\signal_out_reg[0]_0 ,
    buttons_IBUF,
    CLK);
  output \signal_out_reg[0]_0 ;
  input [0:0]buttons_IBUF;
  input CLK;

  wire CLK;
  wire [0:0]buttons_IBUF;
  wire \middle_reg_n_0_[0] ;
  wire \signal_out_reg[0]_0 ;

  FDRE #(
    .INIT(1'b0)) 
    \middle_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(buttons_IBUF),
        .Q(\middle_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \signal_out_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(\middle_reg_n_0_[0] ),
        .Q(\signal_out_reg[0]_0 ),
        .R(1'b0));
endmodule

(* DEBOUNCE_BIT = "19" *) (* FAST_BIT = "5" *) (* SLOW_BIT = "24" *) 
(* NotValidForBitStream *)
module top_cla_4bit
   (clock_100mhz,
    switches,
    buttons,
    leds,
    scope_pin0,
    scope_pin1,
    scope_pin2,
    scope_pin3,
    pmod_pin);
  input clock_100mhz;
  input [15:0]switches;
  input [3:0]buttons;
  output [15:0]leds;
  output scope_pin0;
  output scope_pin1;
  output scope_pin2;
  output scope_pin3;
  output [7:0]pmod_pin;

  wire [3:0]a_saved;
  wire adder_tick;
  wire [1:0]auto_counter;
  wire \auto_counter[0]_i_1_n_0 ;
  wire \auto_counter[1]_i_1_n_0 ;
  wire [3:0]b_saved;
  wire button2_n_1;
  wire button3_n_1;
  wire [3:0]buttons;
  wire [3:0]buttons_IBUF;
  wire carry_in_saved;
  wire carry_out_now;
  wire clock_100mhz;
  wire clock_100mhz_IBUF;
  wire clock_100mhz_IBUF_BUFG;
  wire [24:5]counter_next;
  wire debounce_tick;
  wire [15:0]leds;
  wire [14:13]leds_OBUF;
  wire [3:0]p_0_in;
  wire [7:0]pmod_pin;
  wire [7:0]pmod_pin_OBUF;
  wire scope_pin0;
  wire scope_pin1;
  wire scope_pin2;
  wire scope_pin3;
  wire state;
  wire \sum[3]_i_6_n_0 ;
  wire \sum[3]_i_7_n_0 ;
  wire [3:0]sum_now;
  wire [15:0]switches;
  wire [7:0]switches_IBUF;
  wire sync_switches_n_4;
  wire sync_switches_n_5;
  wire sync_switches_n_6;
  wire sync_switches_n_7;
  wire [3:1]test_a;
  wire [3:0]test_b;

  FDRE #(
    .INIT(1'b0)) 
    \a_saved_reg[0] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(pmod_pin_OBUF[7]),
        .Q(a_saved[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_saved_reg[1] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(test_a[1]),
        .Q(a_saved[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_saved_reg[2] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(test_a[2]),
        .Q(a_saved[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_saved_reg[3] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(test_a[3]),
        .Q(a_saved[3]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \auto_counter[0]_i_1 
       (.I0(auto_counter[0]),
        .O(\auto_counter[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \auto_counter[1]_i_1 
       (.I0(auto_counter[0]),
        .I1(auto_counter[1]),
        .O(\auto_counter[1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \auto_counter_reg[0] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(\auto_counter[0]_i_1_n_0 ),
        .Q(auto_counter[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \auto_counter_reg[1] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(\auto_counter[1]_i_1_n_0 ),
        .Q(auto_counter[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_saved_reg[0] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(test_b[0]),
        .Q(b_saved[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_saved_reg[1] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(test_b[1]),
        .Q(b_saved[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_saved_reg[2] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(test_b[2]),
        .Q(b_saved[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_saved_reg[3] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(test_b[3]),
        .Q(b_saved[3]),
        .R(1'b0));
  button_toggle button0
       (.CLK(clock_100mhz_IBUF_BUFG),
        .buttons_IBUF(buttons_IBUF[0]),
        .debounce_tick(debounce_tick),
        .state(state));
  button_toggle_0 button2
       (.CLK(clock_100mhz_IBUF_BUFG),
        .Q(auto_counter[1]),
        .\auto_counter_reg[1] (button2_n_1),
        .buttons_IBUF(buttons_IBUF[2]),
        .debounce_tick(debounce_tick),
        .leds_OBUF(leds_OBUF[14]),
        .state(state));
  button_toggle_1 button3
       (.CLK(clock_100mhz_IBUF_BUFG),
        .buttons_IBUF(buttons_IBUF[3]),
        .counter_next({counter_next[24],counter_next[5]}),
        .debounce_tick(debounce_tick),
        .leds_OBUF(leds_OBUF[13]),
        .state_reg_0(button3_n_1));
  IBUF \buttons_IBUF[0]_inst 
       (.I(buttons[0]),
        .O(buttons_IBUF[0]));
  IBUF \buttons_IBUF[2]_inst 
       (.I(buttons[2]),
        .O(buttons_IBUF[2]));
  IBUF \buttons_IBUF[3]_inst 
       (.I(buttons[3]),
        .O(buttons_IBUF[3]));
  FDRE #(
    .INIT(1'b0)) 
    carry_in_saved_reg
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(pmod_pin_OBUF[1]),
        .Q(carry_in_saved),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hFEEAA880)) 
    carry_out_i_1
       (.I0(b_saved[3]),
        .I1(a_saved[2]),
        .I2(\sum[3]_i_7_n_0 ),
        .I3(b_saved[2]),
        .I4(a_saved[3]),
        .O(carry_out_now));
  FDRE #(
    .INIT(1'b0)) 
    carry_out_reg
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(carry_out_now),
        .Q(pmod_pin_OBUF[6]),
        .R(1'b0));
  BUFG clock_100mhz_IBUF_BUFG_inst
       (.I(clock_100mhz_IBUF),
        .O(clock_100mhz_IBUF_BUFG));
  IBUF clock_100mhz_IBUF_inst
       (.I(clock_100mhz),
        .O(clock_100mhz_IBUF));
  clock_divider divider
       (.CLK(clock_100mhz_IBUF_BUFG),
        .E(adder_tick),
        .adder_clock_reg_0(button3_n_1),
        .counter_next({counter_next[24],counter_next[5]}),
        .debounce_tick(debounce_tick),
        .leds_OBUF(leds_OBUF[13]),
        .pmod_pin_OBUF(pmod_pin_OBUF[0]));
  OBUF \leds_OBUF[0]_inst 
       (.I(pmod_pin_OBUF[2]),
        .O(leds[0]));
  OBUF \leds_OBUF[10]_inst 
       (.I(1'b0),
        .O(leds[10]));
  OBUF \leds_OBUF[11]_inst 
       (.I(1'b0),
        .O(leds[11]));
  OBUF \leds_OBUF[12]_inst 
       (.I(pmod_pin_OBUF[1]),
        .O(leds[12]));
  OBUF \leds_OBUF[13]_inst 
       (.I(leds_OBUF[13]),
        .O(leds[13]));
  OBUF \leds_OBUF[14]_inst 
       (.I(leds_OBUF[14]),
        .O(leds[14]));
  OBUF \leds_OBUF[15]_inst 
       (.I(pmod_pin_OBUF[0]),
        .O(leds[15]));
  OBUF \leds_OBUF[1]_inst 
       (.I(pmod_pin_OBUF[3]),
        .O(leds[1]));
  OBUF \leds_OBUF[2]_inst 
       (.I(pmod_pin_OBUF[4]),
        .O(leds[2]));
  OBUF \leds_OBUF[3]_inst 
       (.I(pmod_pin_OBUF[5]),
        .O(leds[3]));
  OBUF \leds_OBUF[4]_inst 
       (.I(pmod_pin_OBUF[6]),
        .O(leds[4]));
  OBUF \leds_OBUF[5]_inst 
       (.I(1'b0),
        .O(leds[5]));
  OBUF \leds_OBUF[6]_inst 
       (.I(1'b0),
        .O(leds[6]));
  OBUF \leds_OBUF[7]_inst 
       (.I(1'b0),
        .O(leds[7]));
  OBUF \leds_OBUF[8]_inst 
       (.I(1'b0),
        .O(leds[8]));
  OBUF \leds_OBUF[9]_inst 
       (.I(1'b0),
        .O(leds[9]));
  OBUF \pmod_pin_OBUF[0]_inst 
       (.I(pmod_pin_OBUF[0]),
        .O(pmod_pin[0]));
  OBUF \pmod_pin_OBUF[1]_inst 
       (.I(pmod_pin_OBUF[1]),
        .O(pmod_pin[1]));
  OBUF \pmod_pin_OBUF[2]_inst 
       (.I(pmod_pin_OBUF[2]),
        .O(pmod_pin[2]));
  OBUF \pmod_pin_OBUF[3]_inst 
       (.I(pmod_pin_OBUF[3]),
        .O(pmod_pin[3]));
  OBUF \pmod_pin_OBUF[4]_inst 
       (.I(pmod_pin_OBUF[4]),
        .O(pmod_pin[4]));
  OBUF \pmod_pin_OBUF[5]_inst 
       (.I(pmod_pin_OBUF[5]),
        .O(pmod_pin[5]));
  OBUF \pmod_pin_OBUF[6]_inst 
       (.I(pmod_pin_OBUF[6]),
        .O(pmod_pin[6]));
  OBUF \pmod_pin_OBUF[7]_inst 
       (.I(pmod_pin_OBUF[7]),
        .O(pmod_pin[7]));
  OBUF scope_pin0_OBUF_inst
       (.I(pmod_pin_OBUF[0]),
        .O(scope_pin0));
  OBUF scope_pin1_OBUF_inst
       (.I(pmod_pin_OBUF[1]),
        .O(scope_pin1));
  OBUF scope_pin2_OBUF_inst
       (.I(pmod_pin_OBUF[5]),
        .O(scope_pin2));
  OBUF scope_pin3_OBUF_inst
       (.I(pmod_pin_OBUF[6]),
        .O(scope_pin3));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \sum[0]_i_1 
       (.I0(b_saved[0]),
        .I1(a_saved[0]),
        .I2(carry_in_saved),
        .O(sum_now[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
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
        .I1(\sum[3]_i_6_n_0 ),
        .I2(a_saved[2]),
        .I3(\sum[3]_i_7_n_0 ),
        .O(sum_now[2]));
  LUT6 #(
    .INIT(64'hA5EDA548ED5A485A)) 
    \sum[3]_i_2 
       (.I0(b_saved[3]),
        .I1(\sum[3]_i_6_n_0 ),
        .I2(a_saved[3]),
        .I3(b_saved[2]),
        .I4(\sum[3]_i_7_n_0 ),
        .I5(a_saved[2]),
        .O(sum_now[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h0115577F)) 
    \sum[3]_i_6 
       (.I0(b_saved[1]),
        .I1(a_saved[0]),
        .I2(b_saved[0]),
        .I3(carry_in_saved),
        .I4(a_saved[1]),
        .O(\sum[3]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFEEAA880)) 
    \sum[3]_i_7 
       (.I0(b_saved[1]),
        .I1(b_saved[0]),
        .I2(a_saved[0]),
        .I3(carry_in_saved),
        .I4(a_saved[1]),
        .O(\sum[3]_i_7_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sum_reg[0] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(sum_now[0]),
        .Q(pmod_pin_OBUF[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_reg[1] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(sum_now[1]),
        .Q(pmod_pin_OBUF[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_reg[2] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(sum_now[2]),
        .Q(pmod_pin_OBUF[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_reg[3] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(sum_now[3]),
        .Q(pmod_pin_OBUF[5]),
        .R(1'b0));
  IBUF \switches_IBUF[0]_inst 
       (.I(switches[0]),
        .O(switches_IBUF[0]));
  IBUF \switches_IBUF[1]_inst 
       (.I(switches[1]),
        .O(switches_IBUF[1]));
  IBUF \switches_IBUF[2]_inst 
       (.I(switches[2]),
        .O(switches_IBUF[2]));
  IBUF \switches_IBUF[3]_inst 
       (.I(switches[3]),
        .O(switches_IBUF[3]));
  IBUF \switches_IBUF[4]_inst 
       (.I(switches[4]),
        .O(switches_IBUF[4]));
  IBUF \switches_IBUF[5]_inst 
       (.I(switches[5]),
        .O(switches_IBUF[5]));
  IBUF \switches_IBUF[6]_inst 
       (.I(switches[6]),
        .O(switches_IBUF[6]));
  IBUF \switches_IBUF[7]_inst 
       (.I(switches[7]),
        .O(switches_IBUF[7]));
  synchronizer sync_switches
       (.CLK(clock_100mhz_IBUF_BUFG),
        .D(switches_IBUF),
        .Q({p_0_in,sync_switches_n_4,sync_switches_n_5,sync_switches_n_6,sync_switches_n_7}));
  FDRE #(
    .INIT(1'b0)) 
    \test_a_reg[0] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(sync_switches_n_7),
        .Q(pmod_pin_OBUF[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \test_a_reg[1] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(sync_switches_n_6),
        .Q(test_a[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \test_a_reg[2] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(sync_switches_n_5),
        .Q(test_a[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \test_a_reg[3] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(sync_switches_n_4),
        .Q(test_a[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \test_b_reg[0] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(p_0_in[0]),
        .Q(test_b[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \test_b_reg[1] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(p_0_in[1]),
        .Q(test_b[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \test_b_reg[2] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(p_0_in[2]),
        .Q(test_b[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \test_b_reg[3] 
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(p_0_in[3]),
        .Q(test_b[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    test_carry_reg
       (.C(clock_100mhz_IBUF_BUFG),
        .CE(adder_tick),
        .D(button2_n_1),
        .Q(pmod_pin_OBUF[1]),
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
