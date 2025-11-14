// Adrian Martin De Vera MCPE603-D01

// N-Bit counter design, can work with N number of bits
// Here the default is set to 16 bits
// includes data loading and reset
module n_bit_up_counter #( parameter integer N = 16 )
        (   input wire up, 
            input wire clk,
            input wire load_data,
            input wire reset,
            input wire [N-1:0] input_data,
            output reg [N-1:0] output_data );
  
	always @(posedge clk, posedge reset)
	begin
		// reset takes precedence
		if (reset) // resets to 0
			output_data <= 0;
		else if (load_data)
			output_data  <= input_data; // Loads input data when load_data is high
		else if (up)
			output_data  <= output_data  + 1;
	end
endmodule
