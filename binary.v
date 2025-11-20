module binary(
    input w, reset,
    input clk,
    output z, 
    output [2:0] binaryState
);
    wire Y2, Y1, Y0;
    wire y2, y1, y0;
    
    dff zero(
        .Default(0),
        .D(Y0),
        .clk(clk),
        .reset(reset),
        .Q(y0)
    );
    
    dff one(
        .Default(0),
        .D(Y1),
        .clk(clk),
        .reset(reset),
        .Q(y1)
    );
    
    dff two(
        .Default(0),
        .D(Y2),
        .clk(clk),
        .reset(reset),
        .Q(y2)
    );
    
    assign Y2 = (w & ~y2 & y1 & y0) | (w & y2 & ~y1 & ~y0);
    assign Y1 = (~w & ~y2 & ~y1 & y0) | (~w & ~y2 & y1 & ~y0) | (w & ~y2 & ~y1 & ~y0) | (w & ~y2 & ~y1 & y0) | (w & ~y2 & y1 & ~y0);
    assign Y0 = (~w & ~y2 & ~y1 & ~y0) | (~w & ~y2 & y1 & y0) | (~w & y2 & ~y1 & ~y0) | (w & ~y2 & ~y1 & ~y0) | (w & ~y2 & ~y1 & y0) | (w & ~y2 & y1 & ~y0);
    assign z = y2 | (y1 & ~y0);
    
    assign binaryState[0] = y0;
    assign binaryState[1] = y1;
    assign binaryState[2] = y2;



endmodule