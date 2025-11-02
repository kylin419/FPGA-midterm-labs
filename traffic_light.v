module traffic_light (
    input CLOCK_50,reset,
    output reg G,Y,R,
    output [6:0]out
);
 reg [25:0] div;
 wire clk_div=div[25];
 reg[3:0]timer;
 reg[1:0]state;
 always @(posedge CLOCK_50 or negedge reset) begin
    if(!reset) 
        div<=0;
    else 
        div<=div+1;    
 end  
 always @(posedge clk_div or negedge reset) begin
    if(!reset)begin
        state<=0;
        timer<=15;
    end
    else begin
        if(timer==0)begin
            case(state)
            0:begin
                state<=1;
                timer<=5;
            end
            1:begin
                state<=2;
                timer<=10;
            end
            2:begin
                state<=0;
                timer<=15;
            end
            endcase
        end
        else    
            timer<=timer-1;
    end
 end
 always @(*) begin
    G=0;Y=0;R=0;
    case (state)
        0:G=1;
        1:Y=1;
        2:R=1;  
    endcase
 end
 reg[6:0]seg;
 always @(*) begin
    case (timer)
            4'd0: seg=7'b1000000;
            4'd1: seg=7'b1111001;
            4'd2: seg=7'b0100100;
            4'd3: seg=7'b0110000;
            4'd4: seg=7'b0011001;
            4'd5: seg=7'b0010010;
            4'd6: seg=7'b0000010;
            4'd7: seg=7'b1111000;
            4'd8: seg=7'b0000000;
            4'd9: seg=7'b0010000;
            default: seg=7'b1111111; 
    endcase
 end
 assign out=seg;
endmodule