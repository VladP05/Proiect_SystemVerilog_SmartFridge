class SmartFridge_agent extends uvm_agent;
    `uvm_component_utils(SmartFridge_agent)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    SmartFridge_sequencer sequencer;
    SmartFridge_driver driver;
    SmartFridge_monitor monitor;

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if(get_is_active() == UVM_ACTIVE) begin
            sequencer   = SmartFridge_sequencer::type_id::create("sequencer", this);
            driver      = SmartFridge_driver::type_id::create("driver", this);
        end 

        monitor = SmartFridge_monitor::type_id::create("monitor", this);

    endfunction : build_phase

    function void connect_phase(uvm_phase phase);
        
        if(get_is_active() == UVM_ACTIVE) begin
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end

    endfunction : connect_phase

endclass