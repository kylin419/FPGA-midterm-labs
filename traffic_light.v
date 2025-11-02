module traffic_light(
    input CLOCK_50,KEY0,
    output reg LEDR0,LEDR1,LEDR2,
    output reg[6:0]HEX0
);
localparam [1:0] S_G=2'd0,S_Y=2'd1,S_R=2'd2 ;
localparam [3:0] DUR_G=4'd15,DUR_Y=4'd5,DUR_R=4'd10;
reg[25:0]counter;
reg tick_1hz;
always @(posedge CLOCK_50 or negedge KEY0) begin
    if(!KEY0)begin
        counter<=26'd0;
        tick_1hz<=1'b0;
    end else begin
        counter<=counter+1'b1;
        tick_1hz<=1'b0;
    end
end
reg[1:0]state;
reg[3:0]timer;
always @(posedge CLOCK_50 or negedge KEY0) begin
    if(!KEY0)begin
        state<=S_G;
        timer<=DUR_G;
    end
    else if(tick_1hz)begin
        if(timer==4'd0)begin
            case (state)
                S_G:begin
                    state<=S_Y;timer<=DUR_Y;
                end 
                S_Y:begin
                    state<=S_R;timer<=DUR_R;
                end
                S_R:begin
                    state<=S_G;timer<=DUR_G;
                end
            endcase
        end 
        else 
            timer<=timer-1'b1;
    end
end
always @(*) begin
    LEDR0=0; LEDR1=0; LEDR2=0;
    case (state)
        S_G:LEDR0=1;
        S_Y:LEDR1=1;
        S_R:LEDR2=1; 
    endcase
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
endmodule