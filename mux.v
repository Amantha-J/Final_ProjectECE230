// basic 1 to 2 multiplexer
module mux(

    input in1, in2,
    input sel,
    output reg dout

    );
    
    always@ (in1,in2,sel) 
    begin 
    
    dout <= (sel == 1'b0)? in1 : in2;
    
    end 
endmodule
