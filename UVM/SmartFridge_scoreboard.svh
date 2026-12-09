class SmartFridge_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(SmartFridge_scoreboard)
    
    uvm_analysis_imp #(SmartFridge_seq_item, SmartFridge_scoreboard) item_collected_export;

    bit expected_water_o            = 0;
    bit expected_fridge_led_o       = 0;
    bit expected_freezer_led_o      = 0;
    byte expected_fridge_temp       = 0;
    byte expected_freezer_temp      = 0;
    byte manual_fridge_temp         = 8'd12;
    byte manual_freezer_temp        = -8'sd12;

    bit is_locked                   = 1'd1;

    int lock_cnt                    = 0; //alte semnale depind de acest semnal deci trebuie declarat ca semnal intern
    int inactivity_cnt              = 0;

    typedef enum bit [1:0]{
        MODE_STANDARD       = 2'b00,
        MODE_FV             = 2'b01,
        MODE_VACATION       = 2'b10,
        MODE_CUSTOM         = 2'b11
    } mode;

    mode current_mode = MODE_STANDARD;

    bit prev_btn_mode_i             = 0;
    bit prev_btn_up_i               = 0;
    bit prev_btn_down_i             = 0;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        item_collected_export = new("item_collected_export", this);
    endfunction

    virtual function void write(SmartFridge_seq_item pkt);

        bit mode_pulse                  = pkt.btn_mode_i & !prev_btn_mode_i;
        bit temp_up_pulse               = pkt.btn_up_i & !prev_btn_up_i;
        bit temp_down_pulse             = pkt.btn_down_i & !prev_btn_down_i ;
        bit any_button                  = pkt.btn_up_i | pkt.btn_down_i | pkt.btn_mode_i | pkt.btn_water_i | 
                                          pkt.btn_lock_i | pkt.custom_btn_fridge_i | pkt.custom_btn_freezer_i;
        bit next_is_locked              = is_locked;
        mode next_mode                  = current_mode;
        byte next_fridge_temp           = manual_fridge_temp;
        byte next_freezer_temp          = manual_freezer_temp;
        
        $display("SCB :: packet received, starting analysis!");

        if(pkt.btn_lock_i) begin
            lock_cnt++;
            if(lock_cnt == 30) begin
                next_is_locked = ~is_locked;
                lock_cnt = 0;
            end
        end else begin
            lock_cnt = 0;
        end

        if(!any_button & !is_locked) begin
            inactivity_cnt++;
            if(inactivity_cnt == 300) begin
                next_is_locked = 1;
                inactivity_cnt = 0;
            end
        end else begin
            inactivity_cnt = 0;
        end 

        if(!is_locked && mode_pulse) begin
            
            case (current_mode)
                MODE_STANDARD   : next_mode = MODE_FV; 
                MODE_FV         : next_mode = MODE_VACATION;
                MODE_VACATION   : next_mode = MODE_CUSTOM;
                MODE_CUSTOM     : next_mode = MODE_STANDARD;
                default         : next_mode = MODE_STANDARD;
            endcase

        end

        if(!is_locked && current_mode == MODE_CUSTOM && temp_up_pulse && pkt.custom_btn_fridge_i && manual_fridge_temp < 16) begin
            next_fridge_temp++;
        end else if(!is_locked && current_mode == MODE_CUSTOM && temp_down_pulse && pkt.custom_btn_fridge_i && manual_fridge_temp > 2) begin
            next_fridge_temp--;
        end else if(!is_locked && current_mode == MODE_CUSTOM && temp_up_pulse && pkt.custom_btn_freezer_i && manual_freezer_temp < -4) begin
            next_freezer_temp++;
        end else if(!is_locked && current_mode == MODE_CUSTOM && temp_down_pulse && pkt.custom_btn_freezer_i && manual_freezer_temp > -22) begin
            next_freezer_temp--;
        end

        case(current_mode)

            MODE_STANDARD       : begin

                expected_fridge_temp    = 8'd4;
                expected_freezer_temp   = -8'sd18; 

            end
            MODE_FV             : begin

                expected_fridge_temp    = 8'd2;
                expected_freezer_temp   = -8'sd18; 

            end
            MODE_VACATION       : begin

                expected_fridge_temp    = 8'd12;
                expected_freezer_temp   = -8'sd12; 

            end
            MODE_CUSTOM         : begin

                expected_fridge_temp    = manual_fridge_temp;
                expected_freezer_temp   = manual_freezer_temp; 

            end

        endcase

        expected_water_o = pkt.btn_water_i & !is_locked & !pkt.open_fridge_i;
        expected_fridge_led_o = pkt.open_fridge_i;
        expected_freezer_led_o = pkt.open_freezer_i;

        if(pkt.water_o != expected_water_o) begin
            `uvm_error("SCB_WATER_ERROR", $sformatf("Expected %0b, got %0b", expected_water_o, pkt.water_o));
        end

        if(pkt.fridge_temp_o != expected_fridge_temp) begin
            `uvm_error("SCB_FRIDGE_TEMP_ERROR", $sformatf("Expected %0d, got %0d", expected_fridge_temp, pkt.fridge_temp_o));
        end

        if(pkt.freezer_temp_o != expected_freezer_temp) begin
            `uvm_error("SCB_FREEZER_TEMP_ERROR", $sformatf("Expected %0d, got %0d", expected_freezer_temp, pkt.freezer_temp_o));
        end

        if(pkt.fridge_led_o != expected_fridge_led_o) begin
            `uvm_error("SCB_FRIDGE_LED_ERROR", $sformatf("Expected %0b, got %0b", expected_fridge_led_o, pkt.fridge_led_o));
        end

        if(pkt.freezer_led_o != expected_freezer_led_o) begin
            `uvm_error("SCB_FREEZER_LED_ERROR", $sformatf("Expected %0b, got %0b", expected_freezer_led_o, pkt.freezer_led_o));
        end

        prev_btn_mode_i = pkt.btn_mode_i;
        prev_btn_up_i = pkt.btn_up_i;
        prev_btn_down_i = pkt.btn_down_i;
        is_locked = next_is_locked;
        current_mode = next_mode;
        manual_fridge_temp = next_fridge_temp;
        manual_freezer_temp = next_freezer_temp;
        
    endfunction : write

endclass