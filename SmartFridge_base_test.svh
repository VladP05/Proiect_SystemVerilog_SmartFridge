class SmartFridge_base_test extends uvm_test;
    `uvm_component_utils(SmartFridge_base_test)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    SmartFridge_env env;
    
    virutal function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = SmartFridge_env::type_id::create("env");

    endfunction : build_phase

endclass