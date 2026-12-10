`timescale 1ns / 1ps

module csa_multiplier_tb;

    reg  [3:0] m;
    reg  [3:0] q;
    wire [7:0] p;

    // Device Under Test
    csa_multiplier DUT (
        .m(m),
        .q(q),
        .p(p)
    );

    initial begin

        // Test 1: 14 x 11 = 154
        m = 4'b1110;
        q = 4'b1011;
        #10;

        // Test 2: 9 x 5 = 45
        m = 4'b1001;
        q = 4'b0101;
        #10;

        // Test 3: 3 x 4 = 12
        m = 4'b0011;
        q = 4'b0100;
        #10;

        // Test 4: 15 x 15 = 225
        m = 4'b1111;
        q = 4'b1111;
        #10;

        // Test 5: 0 x 7 = 0
        m = 4'b0000;
        q = 4'b0111;
        #10;

        $finish;

    end

endmodule