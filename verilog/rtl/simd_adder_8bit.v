`timescale 1ns/1ps

module simd_adder_8bit (
    input  [7:0] number_a,
    input  [7:0] number_b,
    input        carry_in,
    input        split_mode,
    output [7:0] sum,
    output       carry_out_lower,
    output       carry_out
);
    wire carry_to_upper = split_mode ? 1'b0 : carry_out_lower;

    cla_4bit lower_half (
        .number_a(number_a[3:0]), .number_b(number_b[3:0]), .carry_in(carry_in),
        .sum(sum[3:0]), .carry_out(carry_out_lower)
    );
    cla_4bit upper_half (
        .number_a(number_a[7:4]), .number_b(number_b[7:4]), .carry_in(carry_to_upper),
        .sum(sum[7:4]), .carry_out(carry_out)
    );
endmodule

module adder_8bit_baseline (
    input  [7:0] number_a,
    input  [7:0] number_b,
    input        carry_in,
    output [7:0] sum,
    output       carry_out
);
    wire carry_middle;

    cla_4bit lower_half (
        .number_a(number_a[3:0]), .number_b(number_b[3:0]), .carry_in(carry_in),
        .sum(sum[3:0]), .carry_out(carry_middle)
    );
    cla_4bit upper_half (
        .number_a(number_a[7:4]), .number_b(number_b[7:4]), .carry_in(carry_middle),
        .sum(sum[7:4]), .carry_out(carry_out)
    );
endmodule

module simd_adder_8bit_registered (
    input            clock,
    input      [7:0] number_a,
    input      [7:0] number_b,
    input            carry_in,
    input            split_mode,
    output reg [7:0] sum,
    output reg       carry_out_lower,
    output reg       carry_out
);
    reg  [7:0] a_saved, b_saved;
    reg        carry_in_saved, split_mode_saved;
    wire [7:0] sum_now;
    wire       carry_out_lower_now, carry_out_now;

    simd_adder_8bit adder (
        .number_a(a_saved), .number_b(b_saved), .carry_in(carry_in_saved), .split_mode(split_mode_saved),
        .sum(sum_now), .carry_out_lower(carry_out_lower_now), .carry_out(carry_out_now)
    );

    always @(posedge clock) begin
        a_saved          <= number_a;
        b_saved          <= number_b;
        carry_in_saved   <= carry_in;
        split_mode_saved <= split_mode;
        sum              <= sum_now;
        carry_out_lower  <= carry_out_lower_now;
        carry_out        <= carry_out_now;
    end
endmodule
