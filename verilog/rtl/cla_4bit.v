`timescale 1ns/1ps

module cla_4bit (
    input  [3:0] number_a,
    input  [3:0] number_b,
    input        carry_in,
    output [3:0] sum,
    output       carry_out
);
    wire [3:0] gen  = number_a & number_b;
    wire [3:0] prop = number_a | number_b;

    wire [4:0] carry;
    assign carry[0] = carry_in;
    assign carry[1] = gen[0]
                    | (prop[0] & carry_in);
    assign carry[2] = gen[1]
                    | (prop[1] & gen[0])
                    | (prop[1] & prop[0] & carry_in);
    assign carry[3] = gen[2]
                    | (prop[2] & gen[1])
                    | (prop[2] & prop[1] & gen[0])
                    | (prop[2] & prop[1] & prop[0] & carry_in);
    assign carry[4] = gen[3]
                    | (prop[3] & gen[2])
                    | (prop[3] & prop[2] & gen[1])
                    | (prop[3] & prop[2] & prop[1] & gen[0])
                    | (prop[3] & prop[2] & prop[1] & prop[0] & carry_in);

    assign sum       = number_a ^ number_b ^ carry[3:0];
    assign carry_out = carry[4];
endmodule

module cla_4bit_registered (
    input            clock,
    input      [3:0] number_a,
    input      [3:0] number_b,
    input            carry_in,
    output reg [3:0] sum,
    output reg       carry_out
);
    reg  [3:0] a_saved, b_saved;
    reg        carry_in_saved;
    wire [3:0] sum_now;
    wire       carry_out_now;

    cla_4bit adder (
        .number_a(a_saved), .number_b(b_saved), .carry_in(carry_in_saved),
        .sum(sum_now), .carry_out(carry_out_now)
    );

    always @(posedge clock) begin
        a_saved        <= number_a;
        b_saved        <= number_b;
        carry_in_saved <= carry_in;
        sum            <= sum_now;
        carry_out      <= carry_out_now;
    end
endmodule
