`timescale 1ns / 1ps

module SmartFridge_tb();

    logic           clk_i_tb;                   //100MHz = 10ns
    logic           rstn_i_tb;
    logic           btn_up_i_tb;
    logic           btn_down_i_tb;
    logic           btn_mode_i_tb;
    logic           btn_water_i_tb;
    logic           btn_lock_i_tb;
    logic           custom_btn_fridge_i_tb;
    logic           custom_btn_freezer_i_tb;
    logic   [7:0]   fridge_temp_o_tb;
    logic   [7:0]   freezer_temp_o_tb;
    logic           water_o_tb;

SmartFridge #(.HOLD_LIMIT(30), .INACTIVITY_LIMIT(300)) SmartFridge_inst(
    .clk_i(clk_i_tb),
    .rstn_i(rstn_i_tb),
    .btn_up_i(btn_up_i_tb),
    .btn_down_i(btn_down_i_tb),
    .btn_mode_i(btn_mode_i_tb),
    .btn_water_i(btn_water_i_tb),
    .btn_lock_i(btn_lock_i_tb),
    .custom_btn_fridge_i(custom_btn_fridge_i_tb),
    .custom_btn_freezer_i(custom_btn_freezer_i_tb),
    .fridge_temp_o(fridge_temp_o_tb),
    .freezer_temp_o(freezer_temp_o_tb),
    .water_o(water_o_tb)
);

initial begin
    clk_i_tb = 0;
    forever #5 clk_i_tb = ~clk_i_tb;
end

initial begin
    rstn_i_tb                       = 0;
    btn_up_i_tb                     = 0;
    btn_down_i_tb                   = 0;
    btn_mode_i_tb                   = 0;
    btn_water_i_tb                  = 0;
    btn_lock_i_tb                   = 0;
    custom_btn_fridge_i_tb          = 0;
    custom_btn_freezer_i_tb         = 0;

    #10;
    rstn_i_tb = 1;

    @(posedge clk_i_tb);
/*
    verificare functionalitate deblocare frigider

    btn_lock_i_tb = 1;
    repeat(25) @(posedge clk_i_tb);

    btn_lock_i_tb = 0;
    repeat(5) @(posedge clk_i_tb);

    btn_lock_i_tb = 1;
    repeat(40) @(posedge clk_i_tb);

    btn_lock_i_tb = 0;
    repeat(5) @(posedge clk_i_tb);
*/
    
/*
    verificare functionalitate de schimbare a modurilor frigiderului + verificare functionalitate inchidere automata

    btn_lock_i_tb = 1;
    repeat(30) @(posedge clk_i_tb);
    
    btn_lock_i_tb = 0;
    repeat(5) @(posedge clk_i_tb);
    //se face unlock, pt 30 de secunde, deci putem schimba modurile frigiderului
    btn_mode_i_tb = 1;
    
    @(posedge clk_i_tb);

    btn_mode_i_tb = 0;
    
    @(posedge clk_i_tb);

    btn_mode_i_tb = 1;
    
    @(posedge clk_i_tb);

    btn_mode_i_tb = 0;
    
    @(posedge clk_i_tb);
    
    btn_mode_i_tb = 1;
    
    @(posedge clk_i_tb);

    btn_mode_i_tb = 0;
    
    repeat(350) @(posedge clk_i_tb);
*/

    $stop();

end

endmodule