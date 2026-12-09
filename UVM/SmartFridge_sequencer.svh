class SmartFridge_sequencer extends uvm_sequencer #(SmartFridge_seq_item);
    `uvm_component_utils(SmartFridge_sequencer)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

endclass