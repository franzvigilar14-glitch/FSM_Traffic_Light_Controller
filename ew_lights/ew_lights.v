module ew_lights(en, ovr, rst, clk, ew_lights, ew_dig);
    // ports
    input en;
    input ovr;
    input rst;
    input clk;
    output reg [4:0] ew_lights;
    output [3:0] ew_dig;

    // timers
    reg [3:0] ew_timer;

    // state registers
    reg [2:0] nxt;
    reg [2:0] pre;

    // state assignment
    localparam [2:0] S0 = 3'b000; 
    localparam [2:0] S1 = 3'b001; 
    localparam [2:0] S2 = 3'b010; 
    localparam [2:0] S3 = 3'b011; 

    assign ew_dig = ew_timer;

    // input block 
    always @(ovr, ew_timer, pre) begin
        case(pre)
            S0: nxt = (ew_timer == 3) ? S1 : S0;
            S1: nxt = (ew_timer == 0) ? S2 : S1;
            S2: nxt = (ew_timer == 0) ? S3 : S2;
            S3: nxt = (ew_timer == 0) ? S0 : S3;
            default: nxt = S0;
        endcase
    end

    // sequential block
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            pre  <= S0;
            ew_timer <= 4'd9;
        end
        else if (en && !ovr) begin
	    pre <= nxt;
            case(nxt)
                S0: begin
                    if (ew_timer == 0) begin
                        ew_timer <= 4'd9;
                    end
                    else begin
                        ew_timer <= ew_timer - 1'b1;
                    end
                end
                S1: begin
 		    ew_timer <= ew_timer - 1'b1;
                end
                S2: begin
		    if (ew_timer == 0) begin
		        ew_timer <= 4'd7;
		    end
		    else begin
		        ew_timer <= ew_timer - 1'b1;
		    end
                end
                S3: begin
                    if (ew_timer == 0) begin
                        ew_timer <= 4'd1;
                    end
                    else begin
                        ew_timer <= ew_timer - 1'b1;
                    end
                end
            endcase
        end
    end
    
    // output block
   always @(pre, ovr) begin
       if (ovr) begin
           ew_lights = 5'b01001;  
       end
       else begin
           case(pre)
               S0: ew_lights = 5'b10001; 
               S1: ew_lights = 5'b01001; 
               S2: ew_lights = 5'b01100; 
               S3: ew_lights = 5'b01010; 
               default: ew_lights = 5'b10001; 
           endcase
       end
   end

endmodule


