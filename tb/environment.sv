`include "transaction.sv"
`include "generator.sv"
`include "driver.sv"
`include "monitor.sv"
`include "scoreboard.sv"

class fifo_environment;
    fifo_generator  gen;
    fifo_driver     drv;
    fifo_monitor    mon;
    fifo_scoreboard scb;
    
    mailbox gen2drv;
    mailbox mon2scb;
    
    virtual fifo_if tif;

    function new(virtual fifo_if tif);
        this.tif = tif;
        gen2drv = new();
        mon2scb = new();
        
        gen = new(gen2drv);
        drv = new(tif, gen2drv);
        mon = new(tif, mon2scb);
        scb = new(mon2scb);
    endfunction

    task test();
        fork
            gen.main();
            drv.main(); 
            mon.main();
            scb.main();
        join_any
    endtask
endclass