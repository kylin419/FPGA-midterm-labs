module led_runner (
    input clk,reset,
    input select,
    output reg [2:0] out
);
reg [25:0]counter;
wire clk_div;
always @(posedge clk or negedge reset) begin
    if(~reset)
    counter<=0;
    else
    counter<=counter+1;
end    
assign clk_div=counter[25];
always @(posedge clk or negedge reset) begin
    if(~reset)
    out<=4'b0001;
    else
    case (select)
        1'b0:out<={out[2:0],out[3]};
        1'b1:out<={out[0],out[3:1]};
        default: 
        out<=out;
    endcase
end
endmodule