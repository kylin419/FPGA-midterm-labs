module moore (
    input CLOCK_50,reset,in,
    output[6:0]out
);
    reg[25:0]div;
    wire clk_div=div[25];
    reg[2:0]state;
    always @(posedge CLOCK_50 or negedge reset) begin
        if(~reset)
            div<=0;
        else 
        div<=div+1;    
    end
    always @(posedge CLOCK_50 or negedge reset) begin
        if(!reset)
            state<=0;
        else 
            case (in)
                1'b0:state<=(state==5)?0:state+1;
                1'b1:state<=(state==0)?3:(state==3)?1:(state==1)?5:(state==5)?4:(state==4)?2:0; 
            endcase    
    end
    reg[6:0]seg;
    always @(*) begin
        case(state)
            3'd0: seg=7'b1000000;
            3'd1: seg=7'b1111001;
            3'd2: seg=7'b0100100;
            3'd3: seg=7'b0110000;
            3'd4: seg=7'b0011001;
            3'd5: seg=7'b0010010;
            default: seg=7'b1111111;
        endcase
    end
    assign out=seg;
endmodule