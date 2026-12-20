`timescale 1ns/1ps

module full_adder (
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire carry
);
    assign sum   = a ^ b ^ cin;
    assign carry = (a & b) | (b & cin) | (cin & a);
endmodule

module parallel_adder (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] s,
    output wire       c3
);
    wire c0, c1, c2;

    full_adder fa0 (.a(a[0]), .b(b[0]), .cin(cin), .sum(s[0]), .carry(c0));
    full_adder fa1 (.a(a[1]), .b(b[1]), .cin(c0),  .sum(s[1]), .carry(c1));
    full_adder fa2 (.a(a[2]), .b(b[2]), .cin(c1),  .sum(s[2]), .carry(c2));
    full_adder fa3 (.a(a[3]), .b(b[3]), .cin(c2),  .sum(s[3]), .carry(c3));
endmodule