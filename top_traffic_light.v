//module for top traffic light controller
module top_traffic_light (ns_timer, ns_lights, ew_timer, ew_lights, clk_in, rst, ovr, en);
    //ports
    input            rst; 
    input            ovr;
    input            en;
    input            clk_in;
    output [0:6]     ns_timer;
    output [4:0]     ns_lights; //bit0 - car red, bit4 - ped red
    output [0:6]     ew_timer;
    output [4:0]     ew_lights;

    //nets
    wire clk_w;
    wire clk_led_w;
    wire [3:0] ns_dig_w;
    wire [3:0] ew_dig_w;
    wire [0:6] ns_seg_w;  
    wire [0:6] ew_seg_w;  
    
    // ns_lights instance
    ns_lights ns_lights_inst (
        .en(en),
        .ovr(ovr),
        .rst(rst),
        .clk(clk_w),
        .ns_lights(ns_lights),
        .ns_dig(ns_dig_w)
    );

    // ew_lights instance
    ew_lights ew_lights_inst (
        .en(en),
        .ovr(ovr),
        .rst(rst),
        .clk(clk_w),
        .ew_lights(ew_lights),
        .ew_dig(ew_dig_w)
    );

    // 7-segment instance - north/south
    bcd_7seg north_south (
        .leds(ns_seg_w),
        .bcd(ns_dig_w)
    );

    // 7-segment instance - east/west
    bcd_7seg east_west (
        .leds(ew_seg_w),
        .bcd(ew_dig_w)
    );

    // clock divider instance
    clk_div #(.PERIOD_OUT(1)) clk_div_ins (
        .clk_in(clk_in),
        .clk_out(clk_w),
        .clk_led(clk_led_w)
    );

    assign ns_timer = ovr ? (clk_led_w ? 7'b0000001 : 7'b0000000) : ns_seg_w;
    assign ew_timer = ovr ? (clk_led_w ? 7'b0000001 : 7'b0000000) : ew_seg_w;

endmodule