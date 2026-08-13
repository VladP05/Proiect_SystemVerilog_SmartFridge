interface SmartFridge_interface(
    input   logic       clk_i,
    input   logic       rstn_i
);

    logic               btn_up_i;
    logic               btn_down_i;
    logic               btn_mode_i;
    logic               btn_water_i;
    logic               btn_lock_i;
    logic               custom_btn_fridge_i;
    logic               custom_btn_freezer_i;
    logic               open_fridge_i;
    logic               open_freezer_i;
    
    logic   [7:0]       fridge_temp_o;
    logic   [7:0]       freezer_temp_o;
    logic               water_o;
    logic               fridge_led_o;
    logic               freezer_led_o;
    
endinterface : SmartFridge_interface