`timescale 1ns/1ps

module alu_tb;

parameter WIDTH = 8;

reg  [WIDTH-1:0] A, B;
reg  [2:0] sel;
wire [WIDTH-1:0] result;
wire zero, carry, overflow;

alu #(WIDTH) uut (
    .A(A),
    .B(B),
    .sel(sel),
    .result(result),
    .zero(zero),
    .carry(carry),
    .overflow(overflow)
);

initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    A = 8'd10; B = 8'd5;

    sel = 3'b000; #10; // ADD
    sel = 3'b001; #10; // SUB
    sel = 3'b010; #10; // AND
    sel = 3'b011; #10; // OR
    sel = 3'b100; #10; // XOR
    sel = 3'b101; #10; // COMPARE

    // Test overflow
    A = 8'd127; B = 8'd1; sel = 3'b000; #10;

    // Test zero
    A = 8'd5; B = 8'd5; sel = 3'b001; #10;

    $finish;
end

endmodule
