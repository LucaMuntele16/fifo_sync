class fifo_monitor;
    virtual fifo_if tif;
    mailbox mon2scb; 

    function new(virtual fifo_if tif, mailbox mon2scb);
        this.tif = tif;
        this.mon2scb = mon2scb;
    endfunction

    task main();
        forever begin
            fifo_transaction trans;
            trans = new();
            
            @(tif.cb); 
            
           
            trans.wr_en    = tif.wr_en;    
            trans.rd_en    = tif.rd_en;    
            trans.data_in  = tif.data_in;  
            
            trans.full     = tif.cb.full;     
            trans.empty    = tif.cb.empty;    
            
            #2
            trans.data_out = tif.cb.data_out; 
            
            mon2scb.put(trans);
            trans.display("MONITOR");
        end
    endtask
endclass