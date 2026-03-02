//=====================================================
// 8-bit Sequential ALU
//=====================================================

module alu_seq (
    input clk,
    input rst,
    input [7:0] A,
    input [7:0] B,
    input [2:0] sel,
    output reg [7:0] result,
    output reg zero,
    output reg carry,
    output reg overflow
);

reg [8:0] temp;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        result   <= 8'b0;
        zero     <= 0;
        carry    <= 0;
        overflow <= 0;
    end
    else begin
        temp = 9'b0;

        case (sel)
            3'b000: temp = A + B;
            3'b001: temp = A - B;
            3'b010: result <= A & B;
            3'b011: result <= A | B;
            3'b100: result <= A ^ B;
            3'b101: result <= (A > B) ? 8'b00000001 : 8'b00000000;
        endcase

        if (sel == 3'b000 || sel == 3'b001)
            result <= temp[7:0];

        carry <= temp[8];
        zero  <= (result == 0);

        overflow <= (sel == 3'b000) ?
                    ((A[7] == B[7]) && (result[7] != A[7])) :
                    (sel == 3'b001) ?
                    ((A[7] != B[7]) && (result[7] != A[7])) :
                    1'b0;
    end
end

endmodule
