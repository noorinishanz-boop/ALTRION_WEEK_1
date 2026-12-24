// Testbench: exhaustive verification of 4-bit Ripple Carry Adder
// Tests 16 x 16 x 2 = 512 input combinations.

module testbench;

reg [3:0] a, b;
reg cin;

wire [3:0] sum;
wire cout;

reg [4:0] expected;

integer i, j, k;
integer errors;

ripple_carry_adder DUT (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin
    errors = 0;

    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            for (k = 0; k < 2; k = k + 1) begin
                a = i;
                b = j;
                cin = k;

                expected = i + j + k;

                #10;

                if ({cout, sum} !== expected) begin
                    $display("FAIL: a=%d b=%d cin=%d got=%b expected=%b",
                             a, b, cin, {cout, sum}, expected);
                    errors = errors + 1;
                end
            end
        end
    end

    if (errors == 0)
        $display("ALL 512 TESTS PASSED!");
    else
        $display("FAILED TESTS = %d", errors);

    $finish;
end

endmodule
