//testbench for top_traffic_light
module testbench;
 //tb signals
    reg            rst;
    reg            ovr;
    reg            en;
    reg            clk_in;
    wire [0:6]     ns_timer;
    wire [4:0]     ns_lights;
    wire [0:6]     ew_timer;
    wire [4:0]     ew_lights;
 
 // instantiate top_timer_leds
 top_traffic_light dut (
 .en(en),
 .ovr(ovr),
 .rst(rst),
 .clk_in(clk_in),
 .ns_timer(ns_timer),
 .ns_lights(ns_lights),
 .ew_lights(ew_lights),
 .ew_timer(ew_timer)
 );
 
 //apply stimuli
 initial clk_in = 1'b0;
 always #1 clk_in = ~clk_in;
 
 initial begin
 	// power-on reset
	        en = 0; ovr = 0; rst = 0; #2;
	        en = 1; ovr = 0; rst = 1; #6;
	        en = 1; ovr = 0; rst = 1; #40;
	        en = 1; ovr = 0; rst = 1; #20;
	        en = 1; ovr = 0; rst = 1; #40;
	        en = 1; ovr = 1; rst = 1; #10;
	        en = 1; ovr = 0; rst = 1; #10;
	        en = 1; ovr = 0; rst = 0; #4;
	        en = 1; ovr = 0; rst = 1; #40;
    end
 
endmodule






