//=====================================================
// 8-bit Carry Lookahead Adder
//=====================================================

module cla8 (
    input  [7:0] A,
    input  [7:0] B,
    input        Cin,
    output [7:0] Sum,
    output       Cout
);

wire [7:0] G, P;
wire [8:0] C;

assign C[0] = Cin;

assign G = A & B;
assign P = A ^ B;

genvar i;
generate
    for (i=0; i<8; i=i+1) begin
        assign C[i+1] = G[i] | (P[i] & C[i]);
    end
endgenerate

assign Sum = P ^ C[7:0];
assign Cout = C[8];

endmodule
