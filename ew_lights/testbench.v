//testbench for ew-lights
module testbench;
 //tb signals
  reg en;
  reg ovr;
  reg rst;
  reg clk;
  wire [4:0] ew_lights;
  wire [3:0] ew_dig;
 
 // instantiate top_timer_leds
 ew_lights dut (
 .en(en),
 .ovr(ovr),
 .rst(rst),
 .clk(clk),
 .ew_lights(ew_lights),
 .ew_dig(ew_dig)

 );
 
 //apply stimuli
 initial clk = 1'b0;
 always #1 clk = ~clk;
 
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





