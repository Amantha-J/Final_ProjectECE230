// an up counter that once had
// dreams of also being a down counter
// General Design:
    // This was an attempt at the up/down counter shown in the class slide 4.5
    // only after developing and extensive troubleshooting did we realize that it only
    // works in up counting mode. 
module counter(
    input en,
    input clk,
    input clear,
    input updown,
    input loadOn,
    input [5:0]load,
    output [5:0]out
    );
    
    //general Wires
    wire mux00out;
    wire mux10out;
    wire mux20out;
    wire mux30out;
    wire mux40out;
    wire mux50out;
    
    wire DFFQnot0;
    wire DFFQnot1;
    wire DFFQnot2;
    wire DFFQnot3;
    wire DFFQnot4;
    wire DFFQnot5;
    
    
    //Wire zone for bit 0
    wire DFF0Q;
    wire mux01out;
    wire mux00in = mux01out ^ en;
   
    mux mux00(
        .in1((mux00in)),
        .in2(load[0]),
        .sel(loadOn),
        .dout(mux00out)
    );
    
    mux mux01(
        .in1(DFF0Q),
        .in2(DFFQnot0),
        .sel(updown),
        .dout(mux01out)
    );
    
    Dflipflop DFF0 (
    .data(mux00out),
    .clk(clk),
    .reset(clear),
    .Q(DFF0Q),
    .Qnot(DFFQnot0)
    );
    
    wire trans01 = en & mux01out;
    assign out[0] = DFF0Q;
    
    // wire zone for bit 1
    wire DFF1Q;
    wire mux11out;
    wire mux10in = mux11out ^ trans01;
    
    mux mux10(
        .in1((mux10in)),
        .in2(load[1]),
        .sel(loadOn),
        .dout(mux10out)
    );
    
    mux mux11(
        .in1(DFF1Q),
        .in2(DFFQnot1),
        .sel(updown),
        .dout(mux11out)
    );
    
    Dflipflop DFF1 (
        .data(mux10out),
        .clk(clk),
        .reset(clear),
        .Q(DFF1Q),
        .Qnot(DFFQnot1)
    );
    
    wire trans02 = trans01 & mux11out;
    assign out[1] = DFF1Q;
    
    // wire zone for bit 2
    wire DFF2Q;
    wire mux21out;
    wire mux20in = mux21out ^ trans02;
    
    mux mux20(
        .in1(mux20in),
        .in2(load[2]),
        .sel(loadOn),
        .dout(mux20out)
    );
    
    mux mux21(
        .in1(DFF2Q),
        .in2(DFFQnot2),
        .sel(updown),
        .dout(mux21out)
    );
    
    Dflipflop DFF2 (
    .data(mux20out),
    .clk(clk),
    .reset(clear),
    .Q(DFF2Q),
    .Qnot(DFFQnot2)
    );
    
    wire trans03 = trans02 & mux21out;
    assign out[2] = DFF2Q;
    
    // wire zone for bit 3
    wire DFF3Q;
    wire mux31out;
    wire mux30in = mux31out ^ trans03;
    
    mux mux30(
        .in1(mux30in),
        .in2(load[3]),
        .sel(loadOn),
        .dout(mux30out)
    );
    
    mux mux31(
        .in1(DFF3Q),
        .in2(DFFQnot3),
        .sel(updown),
        .dout(mux31out)
    );
    
    Dflipflop DFF3 (
    .data(mux30out),
    .clk(clk),
    .reset(clear),
    .Q(DFF3Q),
    .Qnot(DFFQnot3)
    );
    
    wire trans04 = trans03 & mux31out;
    assign out[3] = DFF3Q;
    
    // wire zone for bit 4
    wire DFF4Q;
    wire mux41out;
    wire mux40in = mux41out ^ trans04;
    
    mux mux40(
        .in1(mux40in),
        .in2(load[4]),
        .sel(loadOn),
        .dout(mux40out)
    );
    
    mux mux41(
        .in1(DFF4Q),
        .in2(DFFQnot4),
        .sel(updown),
        .dout(mux41out)
    );
    
    Dflipflop DFF4 (
    .data(mux40out),
    .clk(clk),
    .reset(clear),
    .Q(DFF4Q),
    .Qnot(DFFQnot4)
    );

    wire trans05 = trans04 & mux41out;
    assign out[4] = DFF4Q;
    
    // wire zone for bit 5
    wire DFF5Q;
    wire mux50in = DFF5Q ^ trans05;
    
    mux mux50(
        .in1(mux50in),
        .in2(load[5]),
        .sel(loadOn),
        .dout(mux50out)
    );
    
     Dflipflop DFF5 (
    .data(mux50out),
    .clk(clk),
    .reset(clear),
    .Q(DFF5Q),
    .Qnot()
    );
    
    assign out[5] = DFF5Q;
endmodule
