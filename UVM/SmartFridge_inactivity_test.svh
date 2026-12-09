class SmartFridge_inactivity_test extends SmartFridge_base_test;
    `uvm_component_utils(SmartFridge_inactivity_test)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    SmartFridge_inactivity_sequence inactivity_seq;

    virtual function void build_phase(uvm_phase phase);
    
        super.build_phase(phase);
        inactivity_seq = SmartFridge_inactivity_sequence::type_id::create("inactivity_seq");

    endfunction : build_phase

    virtual task run_phase(uvm_phase phase);
        
        phase.raise_objection(this);

        inactivity_seq.start(env.agent.sequencer);

        phase.drop_objection(this);

    endtask : run_phase

endclass