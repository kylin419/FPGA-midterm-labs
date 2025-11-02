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
 reg[6:0]HEX0;
 always @(*) begin
    case (timer)
      4'h0: HEX0 = 7'b1000000; 
      4'h1: HEX0 = 7'b1111001; 
      4'h2: HEX0 = 7'b0100100; 
      4'h3: HEX0 = 7'b0110000; 
      4'h4: HEX0 = 7'b0011001; 
      4'h5: HEX0 = 7'b0010010; 
      4'h6: HEX0 = 7'b0000010; 
      4'h7: HEX0 = 7'b1111000; 
      4'h8: HEX0 = 7'b0000000; 
      4'h9: HEX0 = 7'b0010000; 
      4'hA: HEX0 = 7'b0001000; 
      4'hB: HEX0 = 7'b0000011; 
      4'hC: HEX0 = 7'b1000110; 
      4'hD: HEX0 = 7'b0100001; 
      4'hE: HEX0 = 7'b0000110; 
      4'hF: HEX0 = 7'b0001110; 
      default: HEX0 = 7'b1111111;
    endcase
 end
 assign out=HEX0;
endmodule