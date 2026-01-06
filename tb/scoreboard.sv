class fifo_scoreboard;
    mailbox mon2scb;
    logic [31:0] scb_fifo [$]; 

    function new(mailbox mon2scb);
        this.mon2scb = mon2scb;
    endfunction

    task main();
        fifo_transaction trans;
        forever begin
            mon2scb.get(trans);
            
            
            if(trans.wr_en && !trans.full) begin
                scb_fifo.push_back(trans.data_in);
                $display("[SCB] Data stored: %0h", trans.data_in);
            end
            
            
            if(trans.rd_en && !trans.empty) begin
                logic [31:0] expected_data;
                expected_data = scb_fifo.pop_front();
                
                if(trans.data_out == expected_data)
                    $display("[SCB] PASS! Data Match: Out=%0h, Exp=%0h", trans.data_out, expected_data);
                else
                    $error("[SCB] FAIL! Data Mismatch: Out=%0h, Exp=%0h", trans.data_out, expected_data);
            end
        end
    endtask
endclass