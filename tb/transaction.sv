

class fifo_transaction;

    // inputs we want to drive into the FIFO
    rand logic [31:0] data_in;
    rand logic        wr_en;
    rand logic        rd_en;
    
    // outputs we expect to see from the FIFO
    // (we don't randomize these because they come from the hardware)
    logic [31:0] data_out;
    logic        full;
    logic        empty;

    // function to print the transaction details for debug
  
    function void display(string name);
        $display("[%s] @%0t: wr=%b, rd=%b, data_in=%0h, data_out=%0h, full=%b, empty=%b", 
                 name, $time, wr_en, rd_en, data_in, data_out, full, empty);
    endfunction

endclass