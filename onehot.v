module onehot(
    input w, reset,
    input clk,
    output z, A, B, C, D, E
);
    wire Anext, Bnext, Cnext, Dnext, Enext;
    wire Astate, Bstate, Cstate, Dstate, Estate;

    dff zero(
        .Default(1),
        .D(Anext),
        .clk(clk),
        .reset(reset),
        .Q(Astate)
    );
    
    dff one(
        .Default(0),
        .D(Bnext),
        .clk(clk),
        .reset(reset),
        .Q(Bstate)
    );
    
    dff two(
        .Default(0),
        .D(Cnext),
        .clk(clk),
        .reset(reset),
        .Q(Cstate)
    );
    
    dff three(
        .Default(0),
        .D(Dnext),
        .clk(clk),
        .reset(reset),
        .Q(Dstate)
    );
    
    dff four(
        .Default(0),
        .D(Enext),
        .clk(clk),
        .reset(reset),
        .Q(Estate)
    );
    
    assign Anext = 0;
    assign Bnext = (Astate & ~w) | (Dstate & ~w) | (Estate & ~w);
    assign Cnext = (Bstate & ~w) | (Cstate & ~w);
    assign Dnext = (Astate & w) | (Bstate & w) | (Cstate & w);
    assign Enext = (Dstate & w) | (Estate & w);
    assign z = Cstate | Estate;
    
    assign A = Astate;
    assign B = Bstate;
    assign C = Cstate;
    assign D = Dstate;
    assign E = Estate;

endmodule