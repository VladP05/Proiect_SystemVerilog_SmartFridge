class SmartFridge_mode_test extends SmartFridge_base_test;
    `uvm_component_utils(SmartFridge_mode_test)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    SmartFridge_mode_sequence mode_seq;

    virtual function void build_phase(uvm_phase phase);
    
        super.build_phase(phase);
        mode_seq = SmartFridge_mode_sequence::type_id::create("mode_seq");

    endfunction : build_phase

    virtual task run_phase(uvm_phase phase);
        
        phase.raise_objection(this);

        mode_seq.start(env.agent.sequencer);

        phase.drop_objection(this);

    endtask : run_phase

endclass