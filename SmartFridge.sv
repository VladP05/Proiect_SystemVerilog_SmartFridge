`timescale 1ns / 1ps

module SmartFridge #(
    parameter int       HOLD_LIMIT              = 32'd300000000,
    parameter longint   INACTIVITY_LIMIT        = 64'd3000000000
)(
    input   logic           clk_i, //100MHz = 10ns
    input   logic           rstn_i,
    input   logic           btn_up_i,
    input   logic           btn_down_i,
    input   logic           btn_mode_i,
    input   logic           btn_water_i,
    input   logic           btn_lock_i,
    input   logic           custom_btn_fridge_i,
    input   logic           custom_btn_freezer_i,
    input   logic           open_fridge_i,
    input   logic           open_freezer_i,

    output  logic   [7:0]   fridge_temp_o,
    output  logic   [7:0]   freezer_temp_o,
    output  logic           water_o,
    output  logic           fridge_led_o,
    output  logic           freezer_led_o
);

    localparam MODE_STANDARD        = 2'b00;
    localparam MODE_FV              = 2'b01;
    localparam MODE_VACATION        = 2'b10;
    localparam MODE_CUSTOM          = 2'b11;

    logic       [1:0]       state, next_state;
    logic       [7:0]       custom_fridge_temp;
    logic       [7:0]       custom_freezer_temp;
    logic                   locked;
    logic       [28:0]      hold_counter; //pt locked = 1
    logic       [31:0]      inactivity_counter; // pt locked = 0;
    logic                   any_btn;
    logic                   prev_btn_mode_i;
    logic                   apasare_noua_mode;
    logic                   prev_btn_up_i;
    logic                   apasare_noua_temp_up;
    logic                   prev_btn_down_i;
    logic                   apasare_noua_temp_down;

    always_ff @(posedge clk_i or negedge rstn_i) begin
        if(!rstn_i) begin
            locked <= 1;
            hold_counter <= 0;
            inactivity_counter <= 0;
        end else if(btn_lock_i && locked) begin
            if(hold_counter == HOLD_LIMIT - 1) begin
                hold_counter <= 0;
                locked <= 0;
            end else begin
                hold_counter <= hold_counter + 1;
            end
        end else if(!btn_lock_i && !locked && !any_btn) begin
            if(inactivity_counter == INACTIVITY_LIMIT - 1) begin
                inactivity_counter <= 0;
                locked <= 1;
            end else begin
                inactivity_counter <= inactivity_counter + 1;
            end
        end else begin
            hold_counter <= 0;
            inactivity_counter <= 0;
        end
    end

    always_ff @(posedge clk_i or negedge rstn_i) begin
        if(!rstn_i) begin
            state <= MODE_STANDARD;
        end else if(!locked) begin
            state <= next_state;
        end
    end

    always_ff @(posedge clk_i or negedge rstn_i) begin
        if(!rstn_i) begin
            prev_btn_mode_i <= 0;
        end else begin
            prev_btn_mode_i <= btn_mode_i;
        end
    end

    always_comb begin
        next_state = state;
        case(state)
            MODE_STANDARD   : begin
                if(apasare_noua_mode) begin
                    next_state = MODE_FV;
                end
            end
            MODE_FV         : begin
                if(apasare_noua_mode) begin
                    next_state = MODE_VACATION;
                end
            end
            MODE_VACATION   : begin
                if(apasare_noua_mode) begin
                    next_state = MODE_CUSTOM;
                end
            end
            MODE_CUSTOM     : begin
                if(apasare_noua_mode) begin
                    next_state = MODE_STANDARD;
                end
            end
            default         : next_state = MODE_STANDARD;
        endcase
    end

    always_ff @(posedge clk_i or negedge rstn_i) begin
        if(!rstn_i) begin
            prev_btn_up_i <= 0;
        end else begin
            prev_btn_up_i <= btn_up_i;
        end
    end

    always_ff @(posedge clk_i or negedge rstn_i) begin
        if(!rstn_i) begin
            prev_btn_down_i <= 0;
        end else begin
            prev_btn_down_i <= btn_down_i;
        end
    end   

    always_ff @(posedge clk_i or negedge rstn_i) begin
        if(!rstn_i) begin
            custom_fridge_temp <= 8'd12;
            custom_freezer_temp <= -8'sd12;
        end else if(!locked) begin
            if(custom_btn_fridge_i && apasare_noua_temp_up && state == MODE_CUSTOM && custom_fridge_temp < 8'd15) begin
                custom_fridge_temp <= custom_fridge_temp + 1;
            end else if(custom_btn_fridge_i && apasare_noua_temp_down && state == MODE_CUSTOM && custom_fridge_temp > 8'd2) begin
                custom_fridge_temp <= custom_fridge_temp - 1;
            end else if(custom_btn_freezer_i && apasare_noua_temp_up && state == MODE_CUSTOM && custom_freezer_temp < -8'sd4) begin
                custom_freezer_temp <= custom_freezer_temp + 1;
            end else if(custom_btn_freezer_i && apasare_noua_temp_down && state == MODE_CUSTOM && custom_freezer_temp > -8'sd22) begin
                custom_freezer_temp <= custom_freezer_temp - 1;
            end
        end
    end

    always_comb begin

        case(state)
            MODE_STANDARD   : begin
                fridge_temp_o = 8'd4;
                freezer_temp_o = -8'sd18;
            end
            MODE_FV         : begin
                fridge_temp_o = 8'd2;
                freezer_temp_o = -8'sd18;
            end
            MODE_VACATION   : begin
                fridge_temp_o = 8'd12;
                freezer_temp_o = -8'sd12;
            end
            MODE_CUSTOM     : begin
                fridge_temp_o = custom_fridge_temp;
                freezer_temp_o = custom_freezer_temp;
            end
            default         : begin
                fridge_temp_o = 8'd12;
                freezer_temp_o = -8'sd12;
            end
        endcase
    end

    assign any_btn = btn_up_i | btn_down_i | btn_mode_i | btn_water_i | btn_lock_i | custom_btn_fridge_i | custom_btn_freezer_i;
    assign water_o = btn_water_i & !locked & !open_fridge_i;
    assign fridge_led_o = open_fridge_i;
    assign freezer_led_o = open_freezer_i;
    assign apasare_noua_mode = btn_mode_i & !prev_btn_mode_i;
    assign apasare_noua_temp_up = btn_up_i & !prev_btn_up_i;
    assign apasare_noua_temp_down = btn_down_i & !prev_btn_down_i;

endmodule