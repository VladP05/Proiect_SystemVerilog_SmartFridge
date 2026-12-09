class SmartFridge_custom_temp_sequence extends uvm_sequence #(SmartFridge_seq_item);
    `uvm_object_utils(SmartFridge_custom_temp_sequence)
    
    function new(string name = "SmartFridge_custom_temp_sequence");
        super.new(name);
    endfunction

    virtual task body();

        req = SmartFridge_seq_item::type_id::create("req");
        start_item(req);

        if(!req.randomize() with{

            btn_up_i                == 0;
            btn_down_i              == 0;
            btn_mode_i              == 0;
            btn_water_i             == 0;
            btn_lock_i              == 1;
            custom_btn_fridge_i     == 0;
            custom_btn_freezer_i    == 0;
            open_fridge_i           == 0;
            open_freezer_i          == 0;
            press_duration          == 34;

        })  begin
                `uvm_fatal("SEQ", "Could not randomize!");
            end

        finish_item(req);

        repeat(3) begin
            req = SmartFridge_seq_item::type_id::create("req");
            start_item(req);

            if(!req.randomize() with{

            btn_up_i                == 0;
            btn_down_i              == 0;
            btn_mode_i              == 1;
            btn_water_i             == 0;
            btn_lock_i              == 0;
            custom_btn_fridge_i     == 0;
            custom_btn_freezer_i    == 0;
            open_fridge_i           == 0;
            open_freezer_i          == 0;
            press_duration          == 5;

            })  begin
                    `uvm_fatal("SEQ", "Could not randomize!");
                end

            finish_item(req);

            req = SmartFridge_seq_item::type_id::create("req");
            start_item(req);

            if(!req.randomize() with{

            btn_up_i                == 0;
            btn_down_i              == 0;
            btn_mode_i              == 0;
            btn_water_i             == 0;
            btn_lock_i              == 0;
            custom_btn_fridge_i     == 0;
            custom_btn_freezer_i    == 0;
            open_fridge_i           == 0;
            open_freezer_i          == 0;
            press_duration          == 5;


            })  begin
                    `uvm_fatal("SEQ", "Could not randomize!");
                end

            finish_item(req);

        end

        repeat(7) begin
            req = SmartFridge_seq_item::type_id::create("req");
            start_item(req);

            if(!req.randomize() with{

            btn_up_i                == 1;
            btn_down_i              == 0;
            btn_mode_i              == 0;
            btn_water_i             == 0;
            btn_lock_i              == 0;
            custom_btn_fridge_i     == 1;
            custom_btn_freezer_i    == 0;
            open_fridge_i           == 0;
            open_freezer_i          == 0;
            press_duration          == 5;


            })  begin
                    `uvm_fatal("SEQ", "Could not randomize!");
                end

            finish_item(req);

            req = SmartFridge_seq_item::type_id::create("req");
            start_item(req);

            if(!req.randomize() with{

            btn_up_i                == 0;
            btn_down_i              == 0;
            btn_mode_i              == 0;
            btn_water_i             == 0;
            btn_lock_i              == 0;
            custom_btn_fridge_i     == 0;
            custom_btn_freezer_i    == 0;
            open_fridge_i           == 0;
            open_freezer_i          == 0;
            press_duration          == 5;


           })  begin
                    `uvm_fatal("SEQ", "Could not randomize!");
                end

            finish_item(req);

        end

        repeat(18) begin
            req = SmartFridge_seq_item::type_id::create("req");
            start_item(req);

            if(!req.randomize() with{

            btn_up_i                == 0;
            btn_down_i              == 1;
            btn_mode_i              == 0;
            btn_water_i             == 0;
            btn_lock_i              == 0;
            custom_btn_fridge_i     == 1;
            custom_btn_freezer_i    == 0;
            open_fridge_i           == 0;
            open_freezer_i          == 0;
            press_duration          == 5;


            })  begin
                    `uvm_fatal("SEQ", "Could not randomize!");
                end

            finish_item(req);

            req = SmartFridge_seq_item::type_id::create("req");
            start_item(req);

            if(!req.randomize() with{

            btn_up_i                == 0;
            btn_down_i              == 0;
            btn_mode_i              == 0;
            btn_water_i             == 0;
            btn_lock_i              == 0;
            custom_btn_fridge_i     == 0;
            custom_btn_freezer_i    == 0;
            open_fridge_i           == 0;
            open_freezer_i          == 0;
            press_duration          == 5;


           })  begin
                    `uvm_fatal("SEQ", "Could not randomize!");
                end

            finish_item(req);

        end

        repeat(10) begin
            req = SmartFridge_seq_item::type_id::create("req");
            start_item(req);

            if(!req.randomize() with{

            btn_up_i                == 1;
            btn_down_i              == 0;
            btn_mode_i              == 0;
            btn_water_i             == 0;
            btn_lock_i              == 0;
            custom_btn_fridge_i     == 0;
            custom_btn_freezer_i    == 1;
            open_fridge_i           == 0;
            open_freezer_i          == 0;
            press_duration          == 5;


            })  begin
                    `uvm_fatal("SEQ", "Could not randomize!");
                end

            finish_item(req);

            req = SmartFridge_seq_item::type_id::create("req");
            start_item(req);

            if(!req.randomize() with{

            btn_up_i                == 0;
            btn_down_i              == 0;
            btn_mode_i              == 0;
            btn_water_i             == 0;
            btn_lock_i              == 0;
            custom_btn_fridge_i     == 0;
            custom_btn_freezer_i    == 0;
            open_fridge_i           == 0;
            open_freezer_i          == 0;
            press_duration          == 5;


           })  begin
                    `uvm_fatal("SEQ", "Could not randomize!");
                end

            finish_item(req);

        end

        repeat(22) begin
            req = SmartFridge_seq_item::type_id::create("req");
            start_item(req);

            if(!req.randomize() with{

            btn_up_i                == 0;
            btn_down_i              == 1;
            btn_mode_i              == 0;
            btn_water_i             == 0;
            btn_lock_i              == 0;
            custom_btn_fridge_i     == 0;
            custom_btn_freezer_i    == 1;
            open_fridge_i           == 0;
            open_freezer_i          == 0;
            press_duration          == 5;


            })  begin
                    `uvm_fatal("SEQ", "Could not randomize!");
                end

            finish_item(req);

            req = SmartFridge_seq_item::type_id::create("req");
            start_item(req);

            if(!req.randomize() with{

            btn_up_i                == 0;
            btn_down_i              == 0;
            btn_mode_i              == 0;
            btn_water_i             == 0;
            btn_lock_i              == 0;
            custom_btn_fridge_i     == 0;
            custom_btn_freezer_i    == 0;
            open_fridge_i           == 0;
            open_freezer_i          == 0;
            press_duration          == 5;


           })  begin
                    `uvm_fatal("SEQ", "Could not randomize!");
                end

            finish_item(req);

        end

    endtask : body

endclass