module top(
    input sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);

    binary binary(
        .w(sw),
        .clk(btnC),
        .reset(btnU),
        .z(led[1]),
        .binaryState(led[9:7])
    );
    
    onehot onehot(
        .w(sw),
        .clk(btnC),
        .reset(btnU),
        .z(led[0]),
        .A(led[2]),
        .B(led[3]),
        .C(led[4]),
        .D(led[5]),
        .E(led[6])
    );

endmodule