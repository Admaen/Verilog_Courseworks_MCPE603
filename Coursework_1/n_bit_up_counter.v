// Adrian Martin De Vera MCPE603-D01

// N-Bit counter design, can work with N number of bits
// Here the default is set to 16 bits
// includes data loading and reset
module n_bit_up_counter #( parameter N = 16 )
        (   input wire up, 
            input wire clk,
            input wire load_data,
            input wire reset,
            input wire [N-1:0] input_data,
            output reg [N-1:0] out_data );
  
    always @(posedge clk, posedge reset)
    // reset takes precedence
    if (reset) // resets to 0
        out_data <= 0;
    else if (load_data)
        out_data  <= input_data; // Loads input data when load_data is high
    else if (up)
        out_data  <= out_data  + 1;
endmodule
