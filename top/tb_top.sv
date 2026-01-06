module tb_top;

    // clock generation
    logic clk;
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // interface
    fifo_if tif(clk);

    // DUT Instance
    fifo_sync #(
        .FIFO_DEPTH(8),
        .DATA_WIDTH(32)
    ) dut (
        .clk(tif.clk),
        .rst_n(tif.rst_n),
        .cs(tif.cs),
        .wr_en(tif.wr_en),
        .rd_en(tif.rd_en),
        .data_in(tif.data_in),
        .data_out(tif.data_out),
        .empty(tif.empty),
        .full(tif.full)
    );

    // environment Handle
    fifo_environment env;

    // Main Test Flow
    initial begin
       
        tif.rst_n = 0;
        tif.cs = 0;
        
        // reset sequence
        #20 tif.rst_n = 1;
        tif.cs = 1;
        
        // create the environment
        env = new(tif);
        
        // set how many random transactions we want
        env.gen.repeat_count = 50; 
        
        // start the test
        $display("--- Starting FIFO Testbench ---");
        env.test(); 
        
        // wait a bit after the generator finishes to let data pass
        #200;
        $display("--- Testbench Finished ---");
        $finish;
    end

    // waveforms
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_top);
    end

endmodule