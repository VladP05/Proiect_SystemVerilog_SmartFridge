class SmartFridge_water_test extends SmartFridge_base_test;
    `uvm_component_utils(SmartFridge_water_test)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    SmartFridge_water_sequence water_seq;

    virtual function void build_phase(uvm_phase phase);
    
        super.build_phase(phase);
        water_seq = SmartFridge_water_sequence::type_id::create("water_seq");

    endfunction : build_phase

    virtual task run_phase(uvm_phase phase);
        
        phase.raise_objection(this);

        water_seq.start(env.agent.sequencer);

        phase.drop_objection(this);

    endtask : run_phase

endclass