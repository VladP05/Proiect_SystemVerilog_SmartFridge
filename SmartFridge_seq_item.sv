class SmartFridge_seq_item extends uvm_sequence_item;
    `uvm_object_utils(SmartFridge_seq_item)

    rand bit            btn_up_i;
    rand bit            btn_down_i;
    rand bit            btn_mode_i;
    rand bit            btn_water_i;
    rand bit            btn_lock_i;
    rand bit            custom_btn_fridge_i;
    rand bit            custom_btn_freezer_i;
    rand bit            open_fridge_i;
    rand bit            open_freezer_i;

    rand int unsigned   press_duration;

    byte                fridge_temp_o;
    byte                freezer_temp_o;
    bit                 water_o;
    bit                 fridge_led_o;
    bit                 freezer_led_o;

    function new(string name = "SmartFridge_seq_item");
        super.new(name);
    endfunction

    constraint up_or_down_c{
        btn_up_i + btn_down_i <= 1;
    };

    constraint open_c{
        btn_water_i + open_fridge_i <= 1;
    };

    constraint press_duration_c{
        press_duration inside {[1 : 35]};
    };

endclass