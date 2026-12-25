`timescale 1ns/1ps

module testbench;
    reg  [3:0] a, b;
    reg cin;
    wire [3:0] s;
    wire c3;

    integer i;
    integer errors;
    reg [4:0] expected;

    parallel_adder dut (
        .a(a),
        .b(b),
        .cin(cin),
        .s(s),
        .c3(c3)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);

        errors = 0;

        for (i = 0; i < 512; i = i + 1) begin
            {a, b, cin} = i[8:0];
            #1;
            expected = a + b + cin;
            if ({c3, s} !== expected) begin
                errors = errors + 1;
                $display("ERROR at t=%0t | a=%b b=%b cin=%b -> got {c3,s}=%b, expected %b",
                         $time, a, b, cin, {c3, s}, expected);
            end
            #9;
        end

        if (errors == 0)
            $display("PASS: All 512 input combinations matched with 0 errors.");
        else
            $display("FAIL: %0d mismatches found out of 512 combinations.", errors);

        $finish;
    end
endmodule
