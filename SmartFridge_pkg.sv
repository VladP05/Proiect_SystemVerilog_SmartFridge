package SmartFridge_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    `include "SmartFridge_seq_item.svh"
    `include "SmartFridge_unlock_sequence.svh"
    `include "SmartFridge_water_sequence.svh"
    `include "SmartFridge_mode_sequence.svh"
    `include "SmartFridge_custom_temp_sequence.svh"
    `include "SmartFridge_inactivity_sequence.svh"
    `include "SmartFridge_sequencer.svh"
    `include "SmartFridge_driver.svh"
    `include "SmartFridge_monitor.svh"
    `include "SmartFridge_agent.svh"
    `include "SmartFridge_scoreboard.svh"
    `include "SmartFridge_coverage_collector.svh"
    `include "SmartFridge_env.svh"
    `include "SmartFridge_base_test.svh"
    `include "SmartFridge_unlock_test.svh"
    `include "SmartFridge_water_test.svh"
    `include "SmartFridge_mode_test.svh"
    `include "SmartFridge_custom_temp_test.svh"
    `include "SmartFridge_inactivity_test.svh"

endpackage : SmartFridge_pkg