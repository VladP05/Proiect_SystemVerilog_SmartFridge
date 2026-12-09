class SmartFridge_water_sequence extends uvm_sequence #(SmartFridge_seq_item);
    `uvm_object_utils(SmartFridge_water_sequence)
    
    function new(string name = "SmartFridge_water_sequence");
        super.new(name);
    endfunction

    virtual task body();

        req = SmartFridge_seq_item::type_id::create("req");
        start_item(req);

        if(!req.randomize() with{
            btn_water_i == 1;
            press_duration == 25;
        })  begin
                `uvm_fatal("SEQ", "Could not randomize!");
            end

        finish_item(req);

//nu ar trebui sa curga apa (water_o = 0);

        req = SmartFridge_seq_item::type_id::create("req");
        start_item(req);

        if(!req.randomize() with{
            btn_lock_i == 1;
            press_duration == 34;
        })  begin
                `uvm_fatal("SEQ", "Could not randomize!");
            end

        finish_item(req);

//se da unlock

        req = SmartFridge_seq_item::type_id::create("req");
        start_item(req);

        if(!req.randomize() with{
            btn_water_i == 1;
            press_duration == 25;
        })  begin
                `uvm_fatal("SEQ", "Could not randomize!");
            end

        finish_item(req);        

//ar trebui sa curga apa (water_o = 1);

        req = SmartFridge_seq_item::type_id::create("req");
        start_item(req);

        if(!req.randomize() with{
            btn_water_i == 1;
            open_fridge_i == 1;
            press_duration == 25;
        })  begin
                `uvm_fatal("SEQ", "Could not randomize!");
            end

        finish_item(req); 

//nu ar trebui sa curga apa deoarece usa frigiderului este deschisa(water_o = 0);

    endtask : body

endclass