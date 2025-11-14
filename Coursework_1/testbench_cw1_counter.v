`timescale 1ns/1ps

module testbench_cw1_counter;

	// Setup clock
	parameter clock_period = 10; // 100MHz period
	reg test_clock;
	initial begin
		test_clock = 0;
	end
	always #(clock_period / 2) test_clock = ~test_clock;

	// Setup testbench signals
	parameter counter_bits = 16;// 16 bits as per classwork 1 requirements

	reg test_up;
	reg test_load_data; // signal to trigger data loading
	reg test_reset;
	reg [counter_bits-1:0] test_input_data; // data for preloading
	wire [counter_bits-1:0] test_output_data; // counter output data
	
	
	// Initialize Device Under Test
	n_bit_up_counter #(.N(counter_bits)) test_device
		(
			.clk(test_clock),
			.up(test_up),
			.reset(test_reset),
			.load_data(test_load_data),
			.input_data(test_input_data),
			.output_data(test_output_data));
			
	// Test program
	
	integer i;
	initial begin
	// Initialize to zero
		test_up <= 0; test_load_data <= 0; test_reset <= 0;
		test_input_data <= 0;
	// Load 0xFACE as example
		#10 test_input_data <= 16'hFACE; // load hexadecimal 0xFACE
		test_load_data <= 1;
		#10 test_load_data <= 0;
		for (i = 0; i < 500; i = i + 1) begin
			#10 test_up <= 1;
		end
		#1000 $finish;
	end
	initial begin
        $monitor("Time=%0t, reset=%b, up=%b, load_data=%b, output_data=%h", 
                 $time, test_reset, test_up, test_load_data, test_output_data);
   end
endmodule