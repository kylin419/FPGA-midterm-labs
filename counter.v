module counter (
    input clk,reset,up_down,
    output reg[6:0]out
);
    reg[25:0]counter;
    reg clk_div;
    reg[3:0]count;
    always @(posedge clk or negedge reset) begin
        if(~reset)begin
            counter<=0;
            count<=0;
            clk_div<=0;
        end
        else begin
            if(counter==26'd250000)begin
               counter<=0;
               clk_div<=~clk_div;
            end 
            else 
            counter<=counter+1;
             if(up_down==1)
                count<=count+1;
                else 
                count<=count-1; 
        end
    end
    always @(*) begin
        case(count)
      4'h0: out = 7'b1000000; 
      4'h1: out = 7'b1111001; 
      4'h2: out = 7'b0100100; 
      4'h3: out = 7'b0110000; 
      4'h4: out = 7'b0011001; 
      4'h5: out = 7'b0010010; 
      4'h6: out = 7'b0000010; 
      4'h7: out = 7'b1111000; 
      4'h8: out = 7'b0000000; 
      4'h9: out = 7'b0010000; 
      4'hA: out = 7'b0001000; 
      4'hB: out = 7'b0000011; 
      4'hC: out = 7'b1000110; 
      4'hD: out = 7'b0100001; 
      4'hE: out = 7'b0000110; 
      4'hF: out = 7'b0001110; 
      default: out = 7'b1111111;
        endcase
    end
endmodule