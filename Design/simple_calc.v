module simple_calc(
    input  [3:0] x,
    input  [3:0] y,
    input  [1:0] op_sel,
    output [7:0] result,
    output       carry_out,
    output       overflow
);

    wire [3:0] sum;
    wire [7:0] product;
    wire [7:0] sum_extended;


    // Add / Subtract
    // op_sel[0] = 0 -> add
    // op_sel[0] = 1 -> subtract
    adder_subtractor #(.n(4)) ADD_SUB (
        .x(x),
        .y(y),
        .add_n(op_sel[0]),
        .s(sum),
        .c_out(carry_out),
        .overflow(overflow)
    );


    // Multiplier
    csa_multiplier MULT (
        .m(x),
        .q(y),
        .p(product)
    );


    // Extend 4-bit sum to 8 bits
    assign sum_extended = {4'b0000, sum};


    // Choose arithmetic result
    // op_sel[1] = 0 -> add/subtract
    // op_sel[1] = 1 -> multiply
    mux_2x1_8bit MUX (
        .a(sum_extended),
        .b(product),
        .sel(op_sel[1]),
        .y(result)
    );

endmodule
