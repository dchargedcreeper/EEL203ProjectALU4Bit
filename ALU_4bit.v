// 4-bit ALU in Verilog
// Works in Vivado (synthesizable and simulatable)

module ALU_4bit (
    input  [3:0] A, B,          // 4-bit inputs
    input  [2:0] ALU_Sel,       // 3-bit select signal
    output reg [3:0] ALU_Out,   // 4-bit output
    output reg CarryOut         // Carry out flag
);

    wire [4:0] tmp; // temporary wire to hold results with carry

    always @(*) begin
        case (ALU_Sel)
            3'b000: begin // Addition
                {CarryOut, ALU_Out} = A + B;
            end
            3'b001: begin // Subtraction
                {CarryOut, ALU_Out} = A - B;
            end
            3'b010: begin // AND
                ALU_Out = A & B;
                CarryOut = 0;
            end
            3'b011: begin // OR
                ALU_Out = A | B;
                CarryOut = 0;
            end
            3'b100: begin // XOR
                ALU_Out = A ^ B;
                CarryOut = 0;
            end
            3'b101: begin // Logical left shift
                ALU_Out = A << 1;
                CarryOut = A[3];
            end
            3'b110: begin // Logical right shift
                ALU_Out = A >> 1;
                CarryOut = A[0];
            end
            3'b111: begin // Greater comparison
                ALU_Out = (A > B) ? 4'b0001 : 4'b0000;
                CarryOut = 0;
            end
            default: begin
                ALU_Out = 4'b0000;
                CarryOut = 0;
            end
        endcase
    end

endmodule
