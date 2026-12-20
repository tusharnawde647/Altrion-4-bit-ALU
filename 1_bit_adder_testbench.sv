`timescale 1ns / 1ps

module tb_full_adder_v;

	// Inputs
	reg a;
	reg b;
	reg cin;

	// Outputs
	wire sum;
	wire cout;

	// Instantiate the Unit Under Test (UUT)
	full_adder uut (
		.a(a), 
		.b(b), 
		.cin(cin), 
		.sum(sum), 
		.cout(cout)
	);

	initial begin
      $dumpfile("dump.vcd");
      $dumpvars(1, uut);
		// Initialize Inputs
		a = 0;b = 0;cin = 0;#10;
	    a = 0;b = 0;cin = 1;#10;
		a = 0;b = 1;cin = 0;#10;
	    a = 0;b = 1;cin = 1;#10;
		a = 1;b = 0;cin = 0;#10;
	    a = 1;b = 0;cin = 1;#10;
		a = 1;b = 1;cin = 0;#10;
	    a = 1;b = 1;cin = 1;#10;
		// Wait 10 ns for global reset to finish
	end
      
endmodule
