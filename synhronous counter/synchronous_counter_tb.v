`timescale 1ns/1ps

module synchronous_counter_tb;

reg clk;
reg reset;
wire [3:0] count;

synchronous_counter uut (
    .clk(clk),
    .reset(reset),
    .count(count)
);

always #5 clk = ~clk;

initial begin
    $monitor("Time = %0t | Reset = %b | Count = %04b",
             $time, reset, count);

    clk = 0;
    reset = 1;

    #10;
    reset = 0;

    #160;

    reset = 1;
    #10;

    $finish;
end

endmodule