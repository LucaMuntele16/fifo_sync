class fifo_driver;
    virtual fifo_if tif;
    mailbox gen2drv; // adding the mailbox

    function new(virtual fifo_if tif, mailbox gen2drv);
        this.tif = tif;
        this.gen2drv = gen2drv;
    endfunction

    
    task main();
        forever begin
            fifo_transaction trans;
            gen2drv.get(trans); 
            
            @(tif.cb); // clock sync
            tif.cb.cs      <= 1'b1;
            tif.cb.wr_en   <= trans.wr_en;
            tif.cb.rd_en   <= trans.rd_en;
            tif.cb.data_in <= trans.data_in;
            
            
            trans.display("DRIVER");
        end
    endtask
endclass