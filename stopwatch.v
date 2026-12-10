//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);
    
    // ensuring reset occurs when 59 is reached
    wire trueReset = (state[5] & state[4] & state[3] & state[1] & state[0]); 
    
    counter watchCounter(
    .en(en),
    .clk(clk),
    .updown(1'b0), // permanently sets counter to up state
    .clear(rst),
    .load(6'b000000),
    .loadOn(trueReset),
    .out(state)
    );
   
endmodule




