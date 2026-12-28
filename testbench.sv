`timescale 1ns/1ps

module tb_alu;
    reg  [3:0] a;
    reg  [3:0] b;
    reg  [2:0] opcode;
    wire [3:0] y;
    wire       zero;
    wire       c_out;
    wire       overflow;

    alu dut (
        .a(a),
        .b(b),
        .opcode(opcode),
        .y(y),
        .zero(zero),
        .c_out(c_out),
        .overflow(overflow)
    );

    integer errors;
    integer op_i, a_i, b_i;

    reg [4:0] exp_sum;
    reg [4:0] exp_diff;
    reg [3:0] exp_y;
    reg       exp_c;
    reg       exp_ovf;
    reg       exp_z;

    task check_vector;
        input [3:0] t_a;
        input [3:0] t_b;
        input [2:0] t_op;
        begin
            a = t_a;
            b = t_b;
            opcode = t_op;
            #1;

            exp_y   = 4'b0000;
            exp_c   = 1'b0;
            exp_ovf = 1'b0;

            case (t_op)
                3'b000: begin
                    exp_sum = {1'b0, t_a} + {1'b0, t_b};
                    exp_y   = exp_sum[3:0];
                    exp_c   = exp_sum[4];
                    exp_ovf = (~t_a[3] & ~t_b[3] & exp_y[3]) | (t_a[3] & t_b[3] & ~exp_y[3]);
                end
                3'b001: begin
                    exp_diff = {1'b0, t_a} + {1'b0, ~t_b} + 5'b00001;
                    exp_y    = exp_diff[3:0];
                    exp_c    = exp_diff[4];
                    exp_ovf  = (~t_a[3] & t_b[3] & exp_y[3]) | (t_a[3] & ~t_b[3] & ~exp_y[3]);
                end
                3'b010: exp_y = t_a & t_b;
                3'b011: exp_y = t_a | t_b;
                3'b100: exp_y = t_a ^ t_b;
                3'b101: begin
                    exp_c = t_a[3];
                    exp_y = {t_a[2:0], 1'b0};
                end
                3'b110: begin
                    exp_c = t_a[0];
                    exp_y = {1'b0, t_a[3:1]};
                end
                default: exp_y = 4'b0000;
            endcase

            exp_z = (exp_y == 4'b0000);

            if ((y !== exp_y) || (c_out !== exp_c) || (overflow !== exp_ovf) || (zero !== exp_z)) begin
                errors = errors + 1;
                $display("FAIL at t=%0t | op=%b a=%b b=%b | got y=%b c=%b v=%b z=%b | exp y=%b c=%b v=%b z=%b",
                         $time, t_op, t_a, t_b, y, c_out, overflow, zero, exp_y, exp_c, exp_ovf, exp_z);
            end
            #9;
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_alu);
        errors = 0;

        // Directed corner cases (easy to inspect in EPWave)
        check_vector(4'd7,   4'd8,   3'b000); // unsigned carry
        check_vector(4'd7,   4'd1,   3'b000); // signed overflow (+7 + +1 = -8)
        check_vector(4'd5,   4'd3,   3'b001); // 5 - 3 = 2, no borrow (c_out=1)
        check_vector(4'd3,   4'd5,   3'b001); // 3 - 5 = -2 (1110), borrow (c_out=0)
        check_vector(4'h8,   4'h1,   3'b001); // -8 - 1 signed overflow
        check_vector(4'b1100,4'b1010,3'b010); // AND
        check_vector(4'b1100,4'b1010,3'b011); // OR
        check_vector(4'b1100,4'b1010,3'b100); // XOR
        check_vector(4'b1011,4'b0000,3'b101); // SLL (c_out=1)
        check_vector(4'b1011,4'b0000,3'b110); // SRL (c_out=1)
        check_vector(4'b0101,4'b0101,3'b001); // ZERO flag test

        // Exhaustive check across all 8 opcodes x 16 A x 16 B = 2048 vectors
        for (op_i = 0; op_i < 8; op_i = op_i + 1) begin
            for (a_i = 0; a_i < 16; a_i = a_i + 1) begin
                for (b_i = 0; b_i < 16; b_i = b_i + 1) begin
                    check_vector(a_i[3:0], b_i[3:0], op_i[2:0]);
                end
            end
        end

        if (errors == 0)
            $display("PASS: All 2048 exhaustive + directed ALU vectors matched with 0 errors.");
        else
            $display("FAIL: %0d mismatches detected.", errors);

        $finish;
    end
endmodule