module add_and_sub (
   input [8:0]SW,
   output [4:0]LEDR
);
wire [3:0]a=SW[3:0];
wire [3:0]b=SW[7:4];
wire select=SW[8];
reg[3:0] out;
reg overflow;

always @(*) begin
    {overflow,out}=select?a+b:a-b;
end
assign LEDR[3:0]=out;
assign LEDR[4]=overflow;
endmodule