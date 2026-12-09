class SmartFridge_base_test extends uvm_test;
    `uvm_component_utils(SmartFridge_base_test)
    
    function new(string name = "SmartFridge_base_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction 

    SmartFridge_env env;
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = SmartFridge_env::type_id::create("env", this);

    endfunction : build_phase

endclass