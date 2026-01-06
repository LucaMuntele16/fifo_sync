// Interface to bundle all FIFO signals together
// This makes it easy to connect the FIFO to our testbench components

interface fifo_if #(parameter int DATA_WIDTH = 32) (input logic clk);
    
    // Control signals
    logic rst_n;
    logic cs;
    logic wr_en;
    logic rd_en;
    
    // Data signals
    logic [DATA_WIDTH-1:0] data_in;
    logic [DATA_WIDTH-1:0] data_out;
    
    // Flags from FIFO
    logic empty;
    logic full;

    // Clocking block: This tells the testbench WHEN to drive/sample signals.
    // It's like a small delay to make sure we don't have timing issues in simulation.
    clocking cb @(posedge clk);
        default input #1ns output #1ns;
        output wr_en, rd_en, cs, data_in;
        input  data_out, empty, full;
    endclocking

    // Modports: These define the "direction" of signals for different parts
    // The Driver will "talk" to the FIFO, the Monitor will just "listen"
    modport DRV (clocking cb, input rst_n);
    modport MON (clocking cb, input rst_n);

endinterface