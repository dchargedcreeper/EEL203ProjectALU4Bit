`timescale 1ns / 1ps

module ALU_4bit_tb;

    reg [3:0] A, B;
    reg [2:0] ALU_Sel;
    wire [3:0] ALU_Out;
    wire CarryOut;

    // Instantiate ALU
    ALU_4bit uut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .ALU_Out(ALU_Out),
        .CarryOut(CarryOut)
    );

    initial begin
        // Initialize inputs
        A = 4'b0011;  // 3
        B = 4'b0101;  // 5

        // Test all operations
        ALU_Sel = 3'b000; #10; // Add
        //ALU_Sel = 3'b001; #10; // Sub
        //ALU_Sel = 3'b010; #10; // AND
        //ALU_Sel = 3'b011; #10; // OR
        //ALU_Sel = 3'b100; #10; // XOR
        //ALU_Sel = 3'b101; #10; // Left shift
        //ALU_Sel = 3'b110; #10; // Right shift
        //ALU_Sel = 3'b111; #10; // Compare

        $stop; // stop simulation
    end
endmodule
