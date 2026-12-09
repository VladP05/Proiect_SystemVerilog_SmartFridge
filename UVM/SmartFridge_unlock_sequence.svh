class SmartFridge_unlock_sequence extends uvm_sequence #(SmartFridge_seq_item);
    `uvm_object_utils(SmartFridge_unlock_sequence)
    
    function new(string name = "SmartFridge_unlock_sequence");
        super.new(name);
    endfunction

    virtual task body();
        req = SmartFridge_seq_item::type_id::create("req");
        start_item(req);
        if(!req.randomize() with {
            
            btn_lock_i              == 1;
            press_duration          == 34;

            btn_up_i                == 0;
            btn_down_i              == 0;
            btn_mode_i              == 0;
            btn_water_i             == 0;
            custom_btn_fridge_i     == 0;
            custom_btn_freezer_i    == 0;
            open_fridge_i           == 0;
            open_freezer_i          == 0;

        })  begin
                `uvm_fatal("SEQ", "Could not randomize!");
            end
        finish_item(req);
    endtask : body

endclass