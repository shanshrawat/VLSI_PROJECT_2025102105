`timescale 1ns/1ps

module top_simd_adder_8bit #(parameter FAST_BIT = 5, parameter SLOW_BIT = 24, parameter DEBOUNCE_BIT = 19) (
    input         clock_100mhz,
    input  [15:0] switches,
    input  [3:0]  buttons,
    output [15:0] leds,
    output        scope_pin0, scope_pin1, scope_pin2, scope_pin3,
    output [7:0]  pmod_pin
);
    wire adder_tick, adder_clock, debounce_tick;
    wire carry_button, split_button, auto_mode, fast;
    wire [15:0] switches_safe;

    clock_divider #(FAST_BIT, SLOW_BIT, DEBOUNCE_BIT) divider (
        .clock(clock_100mhz), .fast(fast), .adder_tick(adder_tick),
        .adder_clock(adder_clock), .debounce_tick(debounce_tick)
    );
    synchronizer #(16) sync_switches (.clock(clock_100mhz), .signal_in(switches), .signal_out(switches_safe));
    button_toggle button0 (.clock(clock_100mhz), .sample_now(debounce_tick), .button(buttons[0]), .state(carry_button));
    button_toggle button1 (.clock(clock_100mhz), .sample_now(debounce_tick), .button(buttons[1]), .state(split_button));
    button_toggle button2 (.clock(clock_100mhz), .sample_now(debounce_tick), .button(buttons[2]), .state(auto_mode));
    button_toggle button3 (.clock(clock_100mhz), .sample_now(debounce_tick), .button(buttons[3]), .state(fast));

    reg [1:0] auto_counter = 0;
    reg [7:0] test_a = 0, test_b = 0;
    reg       test_carry = 0, test_split = 0;
    always @(posedge clock_100mhz) if (adder_tick) begin
        auto_counter <= auto_counter + 1'b1;
        test_a       <= switches_safe[7:0];
        test_b       <= switches_safe[15:8];
        test_carry   <= auto_mode ? auto_counter[1] : carry_button;
        test_split   <= split_button;
    end

    reg  [7:0] a_saved = 0, b_saved = 0, sum = 0;
    reg        carry_in_saved = 0, split_saved = 0, carry_out_lower = 0, carry_out = 0;
    wire [7:0] sum_now;
    wire       carry_out_lower_now, carry_out_now;

    simd_adder_8bit adder (
        .number_a(a_saved), .number_b(b_saved), .carry_in(carry_in_saved), .split_mode(split_saved),
        .sum(sum_now), .carry_out_lower(carry_out_lower_now), .carry_out(carry_out_now)
    );

    always @(posedge clock_100mhz) if (adder_tick) begin
        a_saved         <= test_a;
        b_saved         <= test_b;
        carry_in_saved  <= test_carry;
        split_saved     <= test_split;
        sum             <= sum_now;
        carry_out_lower <= carry_out_lower_now;
        carry_out       <= carry_out_now;
    end

    assign leds       = {adder_clock, auto_mode, test_split, test_carry, fast, 1'b0, carry_out, carry_out_lower, sum};
    assign scope_pin0 = adder_clock;
    assign scope_pin1 = test_carry;
    assign scope_pin2 = sum[7];
    assign scope_pin3 = carry_out;
    assign pmod_pin   = {carry_out, sum[7], sum[4], carry_out_lower, sum[3], test_split, test_carry, adder_clock};
endmodule
