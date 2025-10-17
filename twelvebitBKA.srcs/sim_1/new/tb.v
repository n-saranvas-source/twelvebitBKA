`timescale 1ns / 1ps

module twelvebit_tb;

    
    reg [11:0] a, b;
    reg cin;
    wire [11:0] s;
    wire cout;

    
    twelvebitBKA uut (
        .a(a),
        .b(b),
        .cin(cin),
        .s(s),
        .cout(cout)
    );

    
    initial begin
        
        $monitor("Time=%0d | a=%b | b=%b | cin=%b | sum=%b | cout=%b", $time, a, b, cin, s, cout);
       
       
        a = 12'b111111111111; b = 12'b000000000000; cin = 1; #10;   // Test case 1: Both inputs zero
        a = 12'b100000000001; b = 12'b100000000001; cin = 1; #10;   // Test case 2: Basic addition without carry
        a = 12'b111111111110; b = 12'b000000000001; cin = 1; #10;   // Test case 3: Basic addition with carry-in
        a = 12'b000000111111; b = 12'b000000000001; cin = 1; #10;   // Test case 4: Overflow case
        a = 12'b100000000011; b = 12'b110000000011; cin = 0; #10;   // Test case 5: All bits set, no carry-in
        a = 12'b101010101010; b = 12'b010101010101; cin = 0; #10;   // Test case 6: Alternating bits
        a = 12'b111111111111; b = 12'b111111111111; cin = 1; #10;
        a = 12'b110011001100; b = 12'b001100110011; cin = 1; #10;   // Test case 7: Alternating groups of 2 bits

        $stop; 
    end

endmodule
