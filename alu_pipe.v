//=====================================================
// 8-bit Pipelined ALU with CLA and Multiplier
//=====================================================

module alu_pipe (
    input clk,
    input rst,
    input [7:0] A,
    input [7:0] B,
    input [2:0] sel,
    output reg [15:0] result
);

//-------------------------
// Stage 1 registers
//-------------------------
reg [7:0] add_r, sub_r;
reg [7:0] and_r, or_r, xor_r, cmp_r;
reg [15:0] mul_r;
reg [2:0] sel_r;

// CLA wires
wire [7:0] add_sum;
wire add_cout;

wire [7:0] sub_sum;
wire sub_cout;

// CLA instantiation for ADD
cla8 cla_add (
    .A(A),
    .B(B),
    .Cin(1'b0),
    .Sum(add_sum),
    .Cout(add_cout)
);

// CLA instantiation for SUB (A + ~B + 1)
cla8 cla_sub (
    .A(A),
    .B(~B),
    .Cin(1'b1),
    .Sum(sub_sum),
    .Cout(sub_cout)
);

//-------------------------
// Stage 1: Compute
//-------------------------
always @(posedge clk or posedge rst) begin
    if (rst) begin
        add_r <= 0;
        sub_r <= 0;
        and_r <= 0;
        or_r  <= 0;
        xor_r <= 0;
        cmp_r <= 0;
        mul_r <= 0;
        sel_r <= 0;
    end
    else begin
        add_r <= add_sum;
        sub_r <= sub_sum;
        and_r <= A & B;
        or_r  <= A | B;
        xor_r <= A ^ B;
        cmp_r <= (A > B) ? 8'b00000001 : 8'b00000000;
        mul_r <= A * B;  // Multiplier
        sel_r <= sel;
    end
end

//-------------------------
// Stage 2: Select
//-------------------------
reg [15:0] result_next;

always @(*) begin
    case (sel_r)
        3'b000: result_next = {8'b0, add_r};
        3'b001: result_next = {8'b0, sub_r};
        3'b010: result_next = {8'b0, and_r};
        3'b011: result_next = {8'b0, or_r};
        3'b100: result_next = {8'b0, xor_r};
        3'b101: result_next = {8'b0, cmp_r};
        3'b110: result_next = mul_r;  // Multiplier selected
        default: result_next = 16'b0;
    endcase
end

// Output register
always @(posedge clk or posedge rst) begin
    if (rst)
        result <= 0;
    else
        result <= result_next;
end

endmodule
