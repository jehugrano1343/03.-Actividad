// alu.v
module alu_4bit (
    input [3:0] A, B,
    input [3:0] sel,
    output reg [3:0] result,
    output reg carry_out,
    output reg zero_flag,
    output reg overflow_flag
);

// Definición de las operaciones
parameter ADD  = 4'b0000;
parameter SUB  = 4'b0001;
parameter AND_OP = 4'b0010;
parameter OR_OP  = 4'b0011;
parameter XOR_OP = 4'b0100;
parameter LT   = 4'b0101; // Menor que (<)
parameter GT   = 4'b0110; // Mayor que (>)
parameter EQ   = 4'b0111; // Igual (==)
parameter SLL  = 4'b1000; // Desplazamiento lógico a la izquierda
parameter SRL  = 4'b1001; // Desplazamiento lógico a la derecha
parameter MUL  = 4'b1010; // Multiplicación

// Variable para el resultado de la suma/resta
reg [4:0] temp_add_sub;

always @(*) begin
    // Inicializar banderas y resultado
    result = 4'b0000;
    carry_out = 1'b0;
    zero_flag = 1'b0;
    overflow_flag = 1'b0;

    case (sel)
        ADD: begin
            temp_add_sub = A + B;
            result = temp_add_sub[3:0];
            carry_out = temp_add_sub[4];
            if ((A[3] == B[3]) && (result[3] != A[3]))
                overflow_flag = 1'b1;
        end
        SUB: begin
            temp_add_sub = A - B;
            result = temp_add_sub[3:0];
            carry_out = temp_add_sub[4];
            if ((A[3] != B[3]) && (result[3] != A[3]))
                overflow_flag = 1'b1;
        end
        AND_OP: result = A & B;
        OR_OP:  result = A | B;
        XOR_OP: result = A ^ B;
        LT:     result = (A < B) ? 4'b0001 : 4'b0000;
        GT:     result = (A > B) ? 4'b0001 : 4'b0000;
        EQ:     result = (A == B) ? 4'b0001 : 4'b0000;
        SLL:    result = A << 1;
        SRL:    result = A >> 1;
        MUL:    result = A * B;
        default: result = 4'bx; // Resultado no definido
    endcase

    // Actualizar la bandera de cero (zero_flag)
    if (result == 4'b0000)
        zero_flag = 1'b1;
end

endmodule
