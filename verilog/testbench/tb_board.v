`timescale 1ns/1ps

module tb_board;
    reg clock_100mhz = 0;
    always #5 clock_100mhz = ~clock_100mhz;

    reg  [15:0] switches_1 = 0, switches_2 = 0;
    reg  [3:0]  buttons_1 = 0, buttons_2 = 0;
    wire [15:0] leds_1, leds_2;
    wire [7:0]  pmod_1, pmod_2;
    wire scope1_0, scope1_1, scope1_2, scope1_3, scope2_0, scope2_1, scope2_2, scope2_3;

    top_cla_4bit #(.FAST_BIT(1), .SLOW_BIT(3), .DEBOUNCE_BIT(2)) board_1 (
        .clock_100mhz(clock_100mhz), .switches(switches_1), .buttons(buttons_1), .leds(leds_1),
        .scope_pin0(scope1_0), .scope_pin1(scope1_1), .scope_pin2(scope1_2), .scope_pin3(scope1_3), .pmod_pin(pmod_1));
    top_simd_adder_8bit #(.FAST_BIT(1), .SLOW_BIT(3), .DEBOUNCE_BIT(2)) board_2 (
        .clock_100mhz(clock_100mhz), .switches(switches_2), .buttons(buttons_2), .leds(leds_2),
        .scope_pin0(scope2_0), .scope_pin1(scope2_1), .scope_pin2(scope2_2), .scope_pin3(scope2_3), .pmod_pin(pmod_2));

    integer errors = 0, checks = 0, i;

    reg [8:0]  inputs1_new = 0, inputs1_old = 0;
    reg [17:0] inputs2_new = 0, inputs2_old = 0;

    function [4:0] answer_4bit(input [8:0] v);
        answer_4bit = v[3:0] + v[7:4] + v[8];
    endfunction

    function [9:0] answer_8bit(input [17:0] v);
        reg [4:0] lower, upper;
        begin
            lower = v[3:0] + v[11:8] + v[16];
            upper = v[7:4] + v[15:12] + (v[17] ? 1'b0 : lower[4]);
            answer_8bit = {upper[4], lower[4], upper[3:0], lower[3:0]};
        end
    endfunction

    always @(posedge clock_100mhz) begin
        if (board_1.adder_tick) begin
            inputs1_new <= {board_1.test_carry, board_1.test_b, board_1.test_a};
            inputs1_old <= inputs1_new;
        end
        if (board_2.adder_tick) begin
            inputs2_new <= {board_2.test_split, board_2.test_carry, board_2.test_b, board_2.test_a};
            inputs2_old <= inputs2_new;
        end
    end

    always @(negedge clock_100mhz) begin
        checks = checks + 2;
        if (leds_1[4:0] !== answer_4bit(inputs1_old)) begin
            errors = errors + 1;  if (errors < 10) $display("4-bit board wrong at %0t", $time);
        end
        if (leds_2[9:0] !== answer_8bit(inputs2_old)) begin
            errors = errors + 1;  if (errors < 10) $display("8-bit board wrong at %0t", $time);
        end
        if (scope1_0 !== leds_1[15] || scope1_1 !== leds_1[12] || scope1_2 !== leds_1[3] || scope1_3 !== leds_1[4] ||
            scope2_0 !== leds_2[15] || scope2_1 !== leds_2[12] || scope2_2 !== leds_2[7] || scope2_3 !== leds_2[9]) begin
            errors = errors + 1;  if (errors < 10) $display("scope pin wrong at %0t", $time);
        end
    end

    task press(input integer board, input integer button);
        integer k;
        begin
            for (k = 0; k < 5; k = k + 1) begin
                if (board == 1) buttons_1[button] = ~buttons_1[button]; else buttons_2[button] = ~buttons_2[button];
                #23;
            end
            #1500;
            for (k = 0; k < 5; k = k + 1) begin
                if (board == 1) buttons_1[button] = ~buttons_1[button]; else buttons_2[button] = ~buttons_2[button];
                #17;
            end
            #1500;
        end
    endtask

    task check_bit(input bit_value, input wanted, input [8*40-1:0] message);
        if (bit_value !== wanted) begin errors = errors + 1; $display("%0s", message); end
    endtask

    initial begin
        $dumpfile("tb_board.vcd");
        $dumpvars(0, tb_board);
        #200;
        for (i = 0; i < 300; i = i + 1) begin switches_1 = $random; switches_2 = $random; #(160 + ($random & 63)); end
        press(1, 0);  check_bit(board_1.carry_button, 1, "button 0 did not set carry (4-bit)");
        press(2, 0);  check_bit(board_2.carry_button, 1, "button 0 did not set carry (8-bit)");
        for (i = 0; i < 100; i = i + 1) begin switches_1 = $random; switches_2 = $random; #(160 + ($random & 63)); end
        press(1, 0);  check_bit(board_1.carry_button, 0, "second press did not clear carry (4-bit)");
        press(2, 0);  check_bit(board_2.carry_button, 0, "second press did not clear carry (8-bit)");
        press(2, 1);  check_bit(board_2.split_button, 1, "button 1 did not set split mode");
        for (i = 0; i < 200; i = i + 1) begin switches_2 = $random; #(160 + ($random & 63)); end
        press(1, 3);  press(2, 3);  press(1, 2);  press(2, 2);
        check_bit(board_1.fast && board_2.fast && board_1.auto_mode && board_2.auto_mode, 1, "fast/auto not set");
        switches_1 = 16'h000F;  switches_2 = 16'h00FF;  #4000;
        press(2, 1);  #4000;
        check_bit(board_2.split_button, 0, "split mode not cleared");
        for (i = 0; i < 100; i = i + 1) begin switches_1 = $random; switches_2 = $random; #(40 + ($random & 31)); end
        $display("BOARD: %0d checks, %0d errors -> %s", checks, errors, errors ? "FAIL" : "PASS");
        $finish;
    end
endmodule
