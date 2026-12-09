class SmartFridge_custom_temp_test extends SmartFridge_base_test;
    `uvm_component_utils(SmartFridge_custom_temp_test)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    SmartFridge_custom_temp_sequence custom_temperature_seq;

    virtual function void build_phase(uvm_phase phase);
    
        super.build_phase(phase);
        custom_temperature_seq = SmartFridge_custom_temp_sequence::type_id::create("custom_temp_seq");

    endfunction : build_phase

    virtual task run_phase(uvm_phase phase);
        
        phase.raise_objection(this);

        custom_temperature_seq.start(env.agent.sequencer);

        phase.drop_objection(this);

    endtask : run_phase

endclass