//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);
    
    // enPlus prevents underflow
    wire enPlus = en & (|state);
    wire [5:0]Qout;
    wire [5:0]D;

    assign state[5:0] = Qout[5:0];
    
    DCC bit0(
        .en(enPlus),
        .loadOn(load),
        .loadBit(load_value[0]),
        .D(D[0]),
        .clk(clk),
        .reset(rst),
        .Q(Qout[0])
    );
    
        DCC bit1(
        .en(enPlus),
        .loadOn(load),
        .loadBit(load_value[1]),
        .D(D[1]),
        .clk(clk),
        .reset(rst),
        .Q(Qout[1])
    );
    
        DCC bit2(
        .en(enPlus),
        .loadOn(load),
        .loadBit(load_value[2]),
        .D(D[2]),
        .clk(clk),
        .reset(rst),
        .Q(Qout[2])
    );
    
        DCC bit3(
        .en(enPlus),
        .loadOn(load),
        .loadBit(load_value[3]),
        .D(D[3]),
        .clk(clk),
        .reset(rst),
        .Q(Qout[3])
    );

        DCC bit4(
        .en(enPlus),
        .loadOn(load),
        .loadBit(load_value[4]),
        .D(D[4]),
        .clk(clk),
        .reset(rst),
        .Q(Qout[4])
    );

        DCC bit5(
        .en(enPlus),
        .loadOn(load),
        .loadBit(load_value[5]),
        .D(D[5]),
        .clk(clk),
        .reset(rst),
        .Q(Qout[5])
    );
    
    // logic for next bit of down counting
    assign D[0] = ~Qout[0];
    assign D[1] = Qout[1] ^ ~Qout[0];
    assign D[2] = Qout[2] ^ (~Qout[0] & ~Qout[1]);
    assign D[3] = Qout[3] ^ (~Qout[0] & ~Qout[1] & ~Qout[2]);
    assign D[4] = Qout[4] ^ (~Qout[0] & ~Qout[1] & ~Qout[2] & ~Qout[3]);
    assign D[5] = Qout[5] ^ (~Qout[0] & ~Qout[1] & ~Qout[2] & ~Qout[3] & ~Qout[4]);
    
endmodule