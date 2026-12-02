`timescale 1ns/1ps

module tb_cla_4bit;
    reg        clock = 0;
    reg  [3:0] number_a = 0, number_b = 0;
    reg        carry_in = 0;
    wire [3:0] sum;
    wire       carry_out;

    cla_4bit_registered dut (
        .clock(clock), .number_a(number_a), .number_b(number_b), .carry_in(carry_in),
        .sum(sum), .carry_out(carry_out)
    );

    always #5 clock = ~clock;

    reg [4:0] expected_1 = 0, expected_2 = 0;
    integer   cycle = 0, checks = 0, errors = 0, i;

    task apply(input [3:0] a, input [3:0] b, input c);
        begin
            @(negedge clock);
            if (cycle >= 2) begin
                checks = checks + 1;
                if ({carry_out, sum} !== expected_2) begin
                    errors = errors + 1;
                    $display("ERROR at %0t ns: got %b, expected %b", $time, {carry_out, sum}, expected_2);
                end
            end
            number_a = a;  number_b = b;  carry_in = c;
            expected_2 = expected_1;
            expected_1 = a + b + c;
            cycle = cycle + 1;
        end
    endtask

    initial begin
        $dumpfile("tb_cla_4bit.vcd");
        $dumpvars(0, tb_cla_4bit);
        #100;

        apply(4'b1111, 4'b0000, 0);
        apply(4'b1111, 4'b0000, 1);
        apply(4'b1111, 4'b0000, 0);
        apply(4'b1111, 4'b0000, 1);
        apply(4'b1111, 4'b1111, 1);
        apply(4'b0000, 4'b0000, 0);
        apply(4'b1010, 4'b0101, 1);
        apply(4'b1000, 4'b1000, 0);
        apply(4'b0111, 4'b0001, 0);
        apply(4'b1001, 4'b0110, 1);
        $dumpoff;

        for (i = 0; i < 512; i = i + 1)
            apply(i[3:0], i[7:4], i[8]);
        apply(0, 0, 0);
        apply(0, 0, 0);

        $display("CLA 4-bit: %0d checks, %0d errors -> %s", checks, errors, errors ? "FAIL" : "PASS");
        $finish;
    end
endmodule
