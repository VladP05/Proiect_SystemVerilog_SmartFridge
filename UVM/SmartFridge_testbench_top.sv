`timescale 1ns/1ps

import uvm_pkg::*;
`include "uvm_macros.svh"
import SmartFridge_pkg::*;

module SmartFridge_testbench_top();
    
    bit clk_i_tb;
    bit rstn_i_tb;

    always #5 clk_i_tb = ~clk_i_tb;

    initial begin
        rstn_i_tb = 0;
        #5 rstn_i_tb = 1;
    end

    SmartFridge_interface SmartFridge_if(
        .clk_i(clk_i_tb),
        .rstn_i(rstn_i_tb)
    );

    SmartFridge #(.HOLD_LIMIT(30), .INACTIVITY_LIMIT(300)) DUT(

        .clk_i(SmartFridge_if.clk_i),
        .rstn_i(SmartFridge_if.rstn_i),

        .btn_up_i(SmartFridge_if.btn_up_i),
        .btn_down_i(SmartFridge_if.btn_down_i),
        .btn_mode_i(SmartFridge_if.btn_mode_i),
        .btn_water_i(SmartFridge_if.btn_water_i),
        .btn_lock_i(SmartFridge_if.btn_lock_i),
        .custom_btn_fridge_i(SmartFridge_if.custom_btn_fridge_i),
        .custom_btn_freezer_i(SmartFridge_if.custom_btn_freezer_i),
        .open_fridge_i(SmartFridge_if.open_fridge_i),
        .open_freezer_i(SmartFridge_if.open_freezer_i),

        .fridge_temp_o(SmartFridge_if.fridge_temp_o),
        .freezer_temp_o(SmartFridge_if.freezer_temp_o),
        .water_o(SmartFridge_if.water_o),
        .fridge_led_o(SmartFridge_if.fridge_led_o),
        .freezer_led_o(SmartFridge_if.freezer_led_o)

    );

    initial begin

        uvm_config_db #(virtual SmartFridge_interface)::set(null, "*", "vif", SmartFridge_if);

        run_test("SmartFridge_inactivity_test");

    end

endmodule