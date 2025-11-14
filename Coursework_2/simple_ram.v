// Adrian Martin De Vera
// Implementation of a simple dual port single clock RAM with variable width

module simple_ram #(parameter integer width = 64, // Width of ram block
                    parameter integer depth = 256, // This declares how deep the ram block is
                    parameter integer address_width = $clog2(depth) // this is to estimate the width which fits  
                    )                               // the amount of data from the ram depth
        (   input clk, // Clock input
            input write_enable, // This is just a confirmation signal for writing
            input write, // This is the write signal indicating write operation
            input [width-1:0] write_buffer, // Data is copied from here into the ram
            input [address_width-1:0] write_address, // Target address to write to
            input read, // This is the read signal indicating read operation
            input [address_width-1:0] read_address, // Target address to read from
            output reg [width-1:0] read_buffer // Data is copied from ram into this buffer
        );
        reg [width-1:0] ram_block [depth-1:0];

        always @(posedge clk) begin
            if (write)
                if (write_enable) // Write enable is just an extra step
											// it's possible to write memory without it
                    ram_block[write_address] <= write_buffer;
        end

        always @(posedge clk) begin
            if (read) 
                read_buffer <= ram_block[read_address];
        end

endmodule