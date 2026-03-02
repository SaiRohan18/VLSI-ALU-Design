`timescale 1ns/1ps

module alu_pipe_tb;

reg clk;
reg rst;
reg [7:0] A, B;
reg [2:0] sel;
wire [15:0] result;

// Instantiate ALU
alu_pipe uut (
    .clk(clk),
    .rst(rst),
    .A(A),
    .B(B),
    .sel(sel),
    .result(result)
);

// Clock generation (10ns period)
always #5 clk = ~clk;

initial begin
    $dumpfile("alu_pipe.vcd");
    $dumpvars(0, alu_pipe_tb);

    clk = 0;
    rst = 1;
    A = 0;
    B = 0;
    sel = 0;

    #10;
    rst = 0;

    // -------- TEST CASES --------
    
    // ADD
    A = 10; B = 5; sel = 3'b000;
    #20;

    // SUB
    A = 20; B = 5; sel = 3'b001;
    #20;

    // AND
    A = 8'hAA; B = 8'h0F; sel = 3'b010;
    #20;

    // OR
    A = 8'hAA; B = 8'h0F; sel = 3'b011;
    #20;

    // XOR
    A = 8'hAA; B = 8'h0F; sel = 3'b100;
    #20;

    // CMP
    A = 15; B = 10; sel = 3'b101;
    #20;

    // MULTIPLY
    A = 7; B = 6; sel = 3'b110;
    #20;

    #40;
    $finish;
end

endmodule
