//A refactoring of the 1 to 2 mux
// to allow a 6-bit input and output
module sixbitmux(
    input [5:0]in1, in2,
    input sel,
    output reg [5:0]dout
    );
    
    always@ (in1,in2,sel) 
    begin 
    
    dout <= (sel == 1'b0)? in1 : in2;
    
    end 
endmodule
