`timescale 1ns/1ps

module synchronizer #(parameter WIDTH = 1) (
    input                  clock,
    input      [WIDTH-1:0] signal_in,
    output reg [WIDTH-1:0] signal_out
);
    reg [WIDTH-1:0] middle = 0;
    initial signal_out = 0;
    always @(posedge clock) begin
        middle     <= signal_in;
        signal_out <= middle;
    end
endmodule

module button_toggle (
    input      clock,
    input      sample_now,
    input      button,
    output reg state
);
    wire button_safe;
    reg  sample_old = 0, sample_new = 0, pressed = 0, pressed_before = 0;
    initial state = 0;

    synchronizer sync (.clock(clock), .signal_in(button), .signal_out(button_safe));

    always @(posedge clock) begin
        if (sample_now) begin
            sample_new <= button_safe;
            sample_old <= sample_new;
            if (sample_new == sample_old) pressed <= sample_new;
        end
        pressed_before <= pressed;
        if (pressed && !pressed_before) state <= ~state;
    end
endmodule

module clock_divider #(parameter FAST_BIT = 5, parameter SLOW_BIT = 24, parameter DEBOUNCE_BIT = 19) (
    input      clock,
    input      fast,
    output     adder_tick,
    output reg adder_clock,
    output     debounce_tick
);
    reg  [SLOW_BIT:0] counter = 0;
    wire [SLOW_BIT:0] counter_next = counter + 1'b1;
    initial adder_clock = 0;

    assign adder_tick    = fast ? (&counter[FAST_BIT:0]) : (&counter[SLOW_BIT:0]);
    assign debounce_tick = &counter[DEBOUNCE_BIT:0];

    always @(posedge clock) begin
        counter     <= counter_next;
        adder_clock <= fast ? ~counter_next[FAST_BIT] : ~counter_next[SLOW_BIT];
    end
endmodule
