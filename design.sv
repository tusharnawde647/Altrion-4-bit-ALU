`timescale 1ns/1ps

module alu (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire [2:0] opcode,
    output reg  [3:0] y,
    output reg        zero,
    output reg        c_out,
    output reg        overflow
);
    // 5-bit extended operands to capture carry-out / borrow cleanly
    reg [4:0] sum_ext;
    reg [4:0] diff_ext;
    reg [3:0] b_eff;

    always @(*) begin
        // Safe defaults to prevent inferred latches
        y        = 4'b0000;
        c_out    = 1'b0;
        overflow = 1'b0;
        sum_ext  = 5'b00000;
        diff_ext = 5'b00000;
        b_eff    = b;

        case (opcode)
            3'b000: begin // ADD: a + b
                sum_ext  = {1'b0, a} + {1'b0, b};
                y        = sum_ext[3:0];
                c_out    = sum_ext[4];
                // Signed overflow: A and B same sign, result flips sign
                overflow = (~a[3] & ~b[3] & y[3]) | (a[3] & b[3] & ~y[3]);
            end

            3'b001: begin // SUB: a - b (two's complement: a + (~b + 1))
                b_eff    = ~b;
                diff_ext = {1'b0, a} + {1'b0, ~b} + 5'b00001;
                y        = diff_ext[3:0];
                c_out    = diff_ext[4]; // 1 = no borrow, 0 = borrow
                // Signed overflow: A and B opposite signs, result flips sign from A
                overflow = (~a[3] & b[3] & y[3]) | (a[3] & ~b[3] & ~y[3]);
            end

            3'b010: begin // AND
                y = a & b;
            end

            3'b011: begin // OR
                y = a | b;
            end

            3'b100: begin // XOR
                y = a ^ b;
            end

            3'b101: begin // Shift Left Logical by 1
                c_out = a[3];
                y     = {a[2:0], 1'b0};
            end

            3'b110: begin // Shift Right Logical by 1
                c_out = a[0];
                y     = {1'b0, a[3:1]};
            end

            default: begin // 3'b111: zeroed / NOP
                y        = 4'b0000;
                c_out    = 1'b0;
                overflow = 1'b0;
            end
        endcase

        zero = (y == 4'b0000);
    end
endmodule