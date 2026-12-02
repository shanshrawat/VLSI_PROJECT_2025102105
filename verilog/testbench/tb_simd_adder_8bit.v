`timescale 1ns/1ps

module tb_simd_adder_8bit;
    reg        clock = 0;
    reg  [7:0] number_a = 0, number_b = 0;
    reg        carry_in = 0, split_mode = 0;
    wire [7:0] sum;
    wire       carry_out_lower, carry_out;

    simd_adder_8bit_registered dut (
        .clock(clock), .number_a(number_a), .number_b(number_b), .carry_in(carry_in), .split_mode(split_mode),
        .sum(sum), .carry_out_lower(carry_out_lower), .carry_out(carry_out)
    );

    always #5 clock = ~clock;

    function [9:0] answer(input [7:0] a, input [7:0] b, input c, input split);
        reg [4:0] lower, upper;
        begin
            lower = a[3:0] + b[3:0] + c;
            upper = a[7:4] + b[7:4] + (split ? 1'b0 : lower[4]);
            answer = {upper[4], lower[4], upper[3:0], lower[3:0]};
        end
    endfunction

    reg [9:0] expected_1 = 0, expected_2 = 0;
    integer   cycle = 0, checks = 0, errors = 0, i;

    task apply(input [7:0] a, input [7:0] b, input c, input split);
        begin
            @(negedge clock);
            if (cycle >= 2) begin
                checks = checks + 1;
                if ({carry_out, carry_out_lower, sum} !== expected_2) begin
                    errors = errors + 1;
                    if (errors < 10)
                        $display("ERROR at %0t ns: got %b, expected %b", $time,
                                 {carry_out, carry_out_lower, sum}, expected_2);
                end
            end
            number_a = a;  number_b = b;  carry_in = c;  split_mode = split;
            expected_2 = expected_1;
            expected_1 = answer(a, b, c, split);
            cycle = cycle + 1;
        end
    endtask

    initial begin
        $dumpfile("tb_simd_adder_8bit.vcd");
        $dumpvars(0, tb_simd_adder_8bit);
        #100;

        apply(8'hFF, 8'h00, 0, 0);
        apply(8'hFF, 8'h00, 1, 0);
        apply(8'hFF, 8'h00, 0, 0);
        apply(8'hFF, 8'h00, 1, 1);
        apply(8'hFF, 8'h00, 0, 1);
        apply(8'hFF, 8'h00, 1, 1);
        apply(8'h0F, 8'h01, 0, 0);
        apply(8'h0F, 8'h01, 0, 1);
        apply(8'h0F, 8'h01, 0, 0);
        apply(8'h88, 8'h88, 0, 0);
        apply(8'h88, 8'h88, 0, 1);
        apply(8'hA5, 8'h5A, 1, 0);
        apply(8'hA5, 8'h5A, 1, 1);
        apply(8'h00, 8'h00, 0, 0);
        $dumpoff;

        for (i = 0; i < 262144; i = i + 1)
            apply(i[7:0], i[15:8], i[16], i[17]);
        apply(0, 0, 0, 0);
        apply(0, 0, 0, 0);

        $display("SIMD 8-bit: %0d checks, %0d errors -> %s", checks, errors, errors ? "FAIL" : "PASS");
        $finish;
    end
endmodule
