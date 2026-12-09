class SmartFridge_driver extends uvm_driver #(SmartFridge_seq_item);
    virtual SmartFridge_interface vif;
    
    `uvm_component_utils(SmartFridge_driver)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual SmartFridge_interface)::get(this, "", "vif", vif)) begin
            `uvm_fatal("NO_VIF", {"Virtual interface must be set for:", get_full_name(), ".vif"});
        end
        
    endfunction : build_phase

    virtual task run_phase(uvm_phase phase);
        
        vif.btn_up_i <= 0;
        vif.btn_down_i <= 0;
        vif.btn_mode_i <= 0;
        vif.btn_water_i <= 0;
        vif.btn_lock_i <= 0;
        vif.custom_btn_fridge_i <= 0;
        vif.custom_btn_freezer_i <= 0;
        vif.open_fridge_i <= 0;
        vif.open_freezer_i <= 0;
        
        forever begin
            seq_item_port.get_next_item(req);
            
            drive();

            seq_item_port.item_done();
        end
    endtask : run_phase

    virtual task drive();
    
        @(posedge vif.clk_i);

        vif.btn_up_i <= req.btn_up_i;
        vif.btn_down_i <= req.btn_down_i;
        vif.btn_mode_i <= req.btn_mode_i;
        vif.btn_water_i <= req.btn_water_i;
        vif.btn_lock_i <= req.btn_lock_i;
        vif.custom_btn_fridge_i <= req.custom_btn_fridge_i;
        vif.custom_btn_freezer_i <= req.custom_btn_freezer_i;
        vif.open_fridge_i <= req.open_fridge_i;
        vif.open_freezer_i <= req.open_freezer_i;

        repeat(req.press_duration) @(posedge vif.clk_i);

        vif.btn_up_i <= 0;
        vif.btn_down_i <= 0;
        vif.btn_mode_i <= 0;
        vif.btn_water_i <= 0;
        vif.btn_lock_i <= 0;
        vif.custom_btn_fridge_i <= 0;
        vif.custom_btn_freezer_i <= 0;
        vif.open_fridge_i <= 0;
        vif.open_freezer_i <= 0;

    endtask : drive

endclass