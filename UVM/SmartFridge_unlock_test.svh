class SmartFridge_unlock_test extends SmartFridge_base_test;
    `uvm_component_utils(SmartFridge_unlock_test)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    SmartFridge_unlock_sequence unlock_seq;

    virtual function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        unlock_seq = SmartFridge_unlock_sequence::type_id::create("unlock_seq");

    endfunction : build_phase

    virtual task run_phase(uvm_phase phase);
        
        phase.raise_objection(this);

        unlock_seq.start(env.agent.sequencer);

        phase.drop_objection(this);

    endtask : run_phase

endclass