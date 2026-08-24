class SmartFridge_coverage_collector extends uvm_subscriber #(SmartFridge_seq_item);
    `uvm_component_utils(SmartFridge_coverage_collector)
    
    SmartFridge_seq_item seq_item;

    covergroup cg_smart_fridge;

        option.per_instance = 1;

        cp_btn_water : coverpoint seq_item.btn_water_i{
            bins inactiv    = {0};
            bins activ      = {1};
        }

        cp_btn_up : coverpoint seq_item.btn_up_i{
            bins inactiv    = {0};
            bins activ      = {1};
        }

        cp_btn_down : coverpoint seq_item.btn_down_i{
            bins inactiv    = {0};
            bins activ      = {1};
        }

        cp_open_fridge : coverpoint seq_item.open_fridge_i{
            bins inactiv    = {0};
            bins activ      = {1};
        }
            
        cp_open_freezer : coverpoint seq_item.open_freezer_i{
            bins inactiv    = {0};
            bins activ      = {1};
        }

        cp_fridge_temp : coverpoint seq_item.fridge_temp_o{
            bins low_temp           = {[2 : 4]};
            bins medium_temp        = {[5 : 8]};
            bins high_temp          = {[9 : 16]};
        }

        cp_freezer_temp : coverpoint seq_item.freezer_temp_o{
            bins low_temp           = {[-22 : -16]};
            bins medium_temp        = {[-15 : -8]};
            bins high_temp          = {[-7 : -4]};
        }

        cross_water_x_fridge    : cross cp_btn_water, cp_open_fridge;
        cross_water_x_freezer   : cross cp_btn_water, cp_open_freezer;

    endgroup : cg_smart_fridge
    
    function new(string name = "SmartFridge_coverage_collector" , uvm_component parent = null);
        super.new(name, parent);
        cg_smart_fridge = new();
    endfunction

    virtual function void write(SmartFridge_seq_item pkt);

        this.seq_item = pkt;
        cg_smart_fridge.sample();

    endfunction

endclass