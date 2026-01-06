module fifo_sync #(
    parameter int FIFO_DEPTH = 8,
    parameter int DATA_WIDTH = 32
)(
    input  logic                   clk,
    input  logic                   rst_n,
    input  logic                   cs,      // chip select (to enable the FIFO)
    input  logic                   wr_en,
    input  logic                   rd_en,
    input  logic [DATA_WIDTH-1:0]  data_in,
    output logic [DATA_WIDTH-1:0]  data_out,
    output logic                   empty,
    output logic                   full 
);

    // calculate how many bits we need for the address
    localparam int ADDR_WIDTH = $clog2(FIFO_DEPTH);

    // memory array where data is stored
    logic [DATA_WIDTH-1:0] fifo_mem [0:FIFO_DEPTH-1]; 

    //read and write pointers with extra bit
    logic [ADDR_WIDTH:0] wr_ptr;
    logic [ADDR_WIDTH:0] rd_ptr;

    // write
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_ptr <= '0; // reset the pointer
        end else if (cs && wr_en && !full) begin
            // write data to the current index
            fifo_mem[wr_ptr[ADDR_WIDTH-1:0]] <= data_in;
            // move pointer to the next spot
            wr_ptr <= wr_ptr + 1'b1;
        end
    end

    // read
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rd_ptr   <= '0;
            data_out <= '0;
        end else if (cs && rd_en && !empty) begin
            // get data from the memory
            data_out <= fifo_mem[rd_ptr[ADDR_WIDTH-1:0]];
            // move pointer to the next spot
            rd_ptr   <= rd_ptr + 1'b1;
        end
    end

    
    // empty when pointers are exactly the same
    assign empty = (rd_ptr == wr_ptr);
    
    // full when they point to the same index but MSB is different
    assign full  = (rd_ptr == {~wr_ptr[ADDR_WIDTH], wr_ptr[ADDR_WIDTH-1:0]});

endmodule