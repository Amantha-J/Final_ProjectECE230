// Down Counter Cell
// DFF with load capability due to mux
// mux design taken from handout hint
// DCC Represents a single bit in the down counting circut
module DCC(
        input en,
        input loadOn,
        input loadBit,
        input D,
        input clk,
        input reset,
        output Q
        
    );
    
    wire DFFQ;
    wire enMuxOut;
    wire loadMuxOut;
    
    // wire to ensure Qnot is used
    wire Qnot;
        
    mux enableMux (
        .in1(DFFQ),
        .in2(D),
        .sel(en),
        .dout(enMuxOut)
    );
    
    mux loadMux (
        .in1(enMuxOut),
        .in2(loadBit),
        .sel(loadOn),
        .dout(loadMuxOut)
    );
    
    Dflipflop DFF(
        .data(loadMuxOut),
        .clk(clk),
        .reset(reset),
        .Q(DFFQ),
        .Qnot(Qnot)
    );
    
    assign Q = DFFQ;
    
endmodule
