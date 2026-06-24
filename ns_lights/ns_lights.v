module ns_lights(en, ovr, rst, clk, ns_lights, ns_dig);

    // ports
    input en;
    input ovr;
    input rst;
    input clk;
    output reg [4:0] ns_lights;
    output [3:0] ns_dig;

    // timers
    reg [3:0] ns_timer;

    // state registers
    reg [2:0] nxt;
    reg [2:0] pre;

    // state assignment
    localparam [2:0] S0 = 3'b000; 
    localparam [2:0] S1 = 3'b001; 
    localparam [2:0] S2 = 3'b010; 
    localparam [2:0] S3 = 3'b011; 

    assign ns_dig = ns_timer;

    // input block 
    always @(ns_timer, pre) begin 
        case(pre)
            S0: nxt = (ns_timer == 0) ? S1 : S0;
            S1: nxt = (ns_timer == 0) ? S2 : S1;
            S2: nxt = (ns_timer == 3) ? S3 : S2;
            S3: nxt = (ns_timer == 0) ? S0 : S3;
            default: nxt = S0;
        endcase
    end

    // sequential block
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            pre  <= S0;
            ns_timer <= 4'd7;
        end
        else if (en && !ovr) begin
	    pre <= nxt;
            case(nxt)
                S0: begin
		    if (ns_timer == 0) begin
		        ns_timer <= 4'd7;
		    end
		    else begin
		        ns_timer <= ns_timer - 1'b1;
		    end
		end
                S1: begin
                    if (ns_timer == 0) begin
                        ns_timer <= 4'd1;
                    end
                    else begin
                        ns_timer <= ns_timer - 1'b1;
                    end
                end
                S2: begin
                    if (ns_timer == 0) begin
                        ns_timer <= 4'd9;
                    end
                    else begin
                        ns_timer <= ns_timer - 1'b1;
                    end
                end
                S3: begin
		    ns_timer <= ns_timer - 1'b1;
		end	
                default: begin
                    ns_timer <= 4'd7;
                end
            endcase
        end
    end
    
    // output block
   always @(pre, ovr) begin
       if (ovr) begin
           ns_lights = 5'b01001;  
       end
       else begin
           case(pre)
               S0: ns_lights = 5'b01100; 
               S1: ns_lights = 5'b01010; 
               S2: ns_lights = 5'b10001; 
               S3: ns_lights = 5'b01001; 
               default: ns_lights = 5'b01100; 
           endcase
       end
   end

endmodule

