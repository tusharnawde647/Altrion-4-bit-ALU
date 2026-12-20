`timescale 1ns/1ps

module testbench;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] s;
    wire c3;

    parallel_adder dut (
        .a(a),
        .b(b),
        .cin(cin),
        .s(s),
        .c3(c3)         );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);

        a = 4'b0101; b = 4'b1010; cin = 1'b0; #10; 
        $display("t=%0t | a=%b b=%b cin=%b -> s=%b c3=%b", $time, a, b, cin, s, c3);

        a = 4'b1000; b = 4'b0011; cin = 1'b0; #10; 
        $display("t=%0t | a=%b b=%b cin=%b -> s=%b c3=%b", $time, a, b, cin, s, c3);

        a = 4'b1111; b = 4'b0001; cin = 1'b0; #10;
        $display("t=%0t | a=%b b=%b cin=%b -> s=%b c3=%b", $time, a, b, cin, s, c3);

        a = 4'b1111; b = 4'b1111; cin = 1'b1; #10; 
        $display("t=%0t | a=%b b=%b cin=%b -> s=%b c3=%b", $time, a, b, cin, s, c3);

        $finish;
    end
endmodule