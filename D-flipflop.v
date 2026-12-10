// adjusted DFF to have async. reset
module Dflipflop(
    input data, clk, reset,
    output reg Q,
    output Qnot
    );
    
    initial begin
       Q <= 0;
    end
    
    always@(posedge clk, posedge reset)
    begin
    if (reset) begin
        Q <= 1'b0;
    end
    else begin 
        Q <= data;
        end
    end    
    assign Qnot = ~Q;        
     
endmodule
