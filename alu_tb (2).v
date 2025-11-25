// alu_tb.v
`timescale 1ns / 1ps

module alu_tb;

// Entradas del testbench
reg [3:0] A, B;
reg [3:0] sel;

// Salidas de la ALU que se conectarán al testbench
wire [3:0] result;
wire carry_out;
wire zero_flag;
wire overflow_flag;

// Instancia de la ALU que vamos a probar
alu_4bit UUT (
    .A(A),
    .B(B),
    .sel(sel),
    .result(result),
    .carry_out(carry_out),
    .zero_flag(zero_flag),
    .overflow_flag(overflow_flag)
);

// Bloque de inicialización para la simulación
initial begin
    // Inicializar todas las señales
    A = 4'b0000;
    B = 4'b0000;
    sel = 4'b0000;

    // Pruebas para cada operación
    #10 A = 4'b0011; B = 4'b0101; sel = 4'b0000; // Suma (3 + 5 = 8)
    #10 A = 4'b0101; B = 4'b0011; sel = 4'b0001; // Resta (5 - 3 = 2)
    #10 A = 4'b1000; B = 4'b0110; sel = 4'b0001; // Resta con resultado negativo (8 - 6 = 2, sin signo en 4 bits)
    #10 A = 4'b0101; B = 4'b0011; sel = 4'b0010; // AND (5 & 3 = 1)
    #10 A = 4'b0101; B = 4'b0011; sel = 4'b0011; // OR (5 | 3 = 7)
    #10 A = 4'b0101; B = 4'b0011; sel = 4'b0100; // XOR (5 ^ 3 = 6)
    #10 A = 4'b1010; B = 4'b0101; sel = 4'b0101; // Menor que (10 < 5?)
    #10 A = 4'b1010; B = 4'b0101; sel = 4'b0110; // Mayor que (10 > 5?)
    #10 A = 4'b1010; B = 4'b1010; sel = 4'b0111; // Igual (10 == 10?)
    #10 A = 4'b0010; B = 4'b0000; sel = 4'b1000; // SLL (2 << 1 = 4)
    #10 A = 4'b0100; B = 4'b0000; sel = 4'b1001; // SRL (4 >> 1 = 2)
    #10 A = 4'b0011; B = 4'b0010; sel = 4'b1010; // Multiplicación (3 * 2 = 6)
    #10 A = 4'b0000; B = 4'b0000; sel = 4'b0000; // Test de Zero Flag
    #10 A = 4'b0111; B = 4'b0001; sel = 4'b0000; // Test de Overflow (7+1 = 8)
    #10 $finish;
end

endmodule
