class SmartFridge_monitor extends uvm_monitor;
    `uvm_component_utils(SmartFridge_monitor)
    
    virtual SmartFridge_interface vif;

    uvm_analysis_port #(SmartFridge_seq_item) item_collected_port;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        item_collected_port = new("item_collected_port", this);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);
        if(!uvm_config_db#(virtual SmartFridge_interface)::get(this, "", "vif", vif)) begin
            `uvm_fatal("NO_VIF", {"Virtual interface must be set for:", get_full_name(), ".vif"});
        end

    endfunction : build_phase

    virtual task run_phase(uvm_phase phase);
        
        SmartFridge_seq_item smartfridge_seq_item;
        bit any_btn;
        
        forever begin
            @(posedge vif.clk_i);

            any_btn =   vif.btn_up_i || vif.btn_down_i || vif.btn_mode_i || vif.btn_water_i || vif.btn_lock_i ||
                        vif.custom_btn_fridge_i || vif.custom_btn_freezer_i || vif.open_fridge_i || vif.open_freezer_i;

            if(vif.rstn_i && any_btn) begin
                    
                    smartfridge_seq_item = SmartFridge_seq_item::type_id::create("smartfridge_seq_item");

                    smartfridge_seq_item.btn_up_i               = vif.btn_up_i;
                    smartfridge_seq_item.btn_down_i             = vif.btn_down_i;
                    smartfridge_seq_item.btn_mode_i             = vif.btn_mode_i;
                    smartfridge_seq_item.btn_water_i            = vif.btn_water_i;
                    smartfridge_seq_item.btn_lock_i             = vif.btn_lock_i;
                    smartfridge_seq_item.custom_btn_fridge_i    = vif.custom_btn_fridge_i;
                    smartfridge_seq_item.custom_btn_freezer_i   = vif.custom_btn_freezer_i;
                    smartfridge_seq_item.open_fridge_i          = vif.open_fridge_i;
                    smartfridge_seq_item.open_freezer_i         = vif.open_freezer_i;

                    smartfridge_seq_item.fridge_temp_o          = vif.fridge_temp_o;
                    smartfridge_seq_item.freezer_temp_o         = vif.freezer_temp_o;
                    smartfridge_seq_item.water_o                = vif.water_o;
                    smartfridge_seq_item.fridge_led_o           = vif.fridge_led_o;
                    smartfridge_seq_item.freezer_led_o          = vif.freezer_led_o;

                    item_collected_port.write(smartfridge_seq_item);
            end

        end

    endtask : run_phase

endclass