//=====================================================
// 8-bit ALU Design
//=====================================================

module alu #(
    parameter WIDTH = 8
)(
    input  [WIDTH-1:0] A,
    input  [WIDTH-1:0] B,
    input  [2:0] sel,
    output reg [WIDTH-1:0] result,
    output zero,
    output carry,
    output overflow
);

reg [WIDTH:0] temp;  // extra bit for carry

always @(*) begin
    temp   = 9'b000000000;
    result = 8'b00000000;

    case (sel)
        3'b000: temp = A + B;
        3'b001: temp = A - B;
        3'b010: result = A & B;
        3'b011: result = A | B;
        3'b100: result = A ^ B;
        3'b101: result = (A > B) ? 8'b00000001 : 8'b00000000;
    endcase

    if (sel == 3'b000 || sel == 3'b001)
        result = temp[7:0];
end
assign carry = temp[WIDTH];
assign zero  = (result == 0);

// Overflow detection (for signed add/sub)
assign overflow = (sel == 3'b000) ? 
                  ((A[WIDTH-1] == B[WIDTH-1]) && 
                   (result[WIDTH-1] != A[WIDTH-1])) :
                  
                  (sel == 3'b001) ? 
                  ((A[WIDTH-1] != B[WIDTH-1]) && 
                   (result[WIDTH-1] != A[WIDTH-1])) :
                  
                  1'b0;

endmodule
