
    class fifo_generator;

    fifo_transaction trans;     // our transaction object
    mailbox gen2drv;            // mailbox to send data to Driver
    int repeat_count;           // how many transactions to generate

    // constructor: we pass the mailbox from the top level
    function new(mailbox gen2drv);
        this.gen2drv = gen2drv;
    endfunction

    
    task main();
        repeat(repeat_count) begin
            trans = new(); // create a new transaction object
            
            // randomize the data and if it fails -> stop the simulation.
            if (!trans.randomize()) begin
                $fatal("Gen: Randomization failed!");
            end
            
            // put the transaction into the mailbox
            gen2drv.put(trans);
            
            trans.display("GEN");
        end
    endtask

endclass