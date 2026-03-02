//=====================================================
// 4-bit ALU
//=====================================================

module alu4 (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] sel,
    output reg [3:0] result,
    output zero,
    output carry,
    output overflow
);

reg [4:0] temp;  // 5-bit for carry

always @(*) begin
    temp   = 5'b00000;
    result = 4'b0000;

    case (sel)
        3'b000: temp = A + B;
        3'b001: temp = A - B;
        3'b010: result = A & B;
        3'b011: result = A | B;
        3'b100: result = A ^ B;
        3'b101: result = (A > B) ? 4'b0001 : 4'b0000;
    endcase

    if (sel == 3'b000 || sel == 3'b001)
        result = temp[3:0];
end

assign carry = temp[4];
assign zero  = (result == 4'b0000);

// Signed overflow detection
assign overflow = (sel == 3'b000) ?
                  ((A[3] == B[3]) && (result[3] != A[3])) :

                  (sel == 3'b001) ?
                  ((A[3] != B[3]) && (result[3] != A[3])) :

                  1'b0;

endmodule
