module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum );

    wire [99:0] internal_cout; 
    wire [99:0] internal_cin = {internal_cout[98:0], cin};

    adder1 adders[99:0] (
        .a(a),
        .b(b),
        .cin(internal_cin),   // Jede Stufe bekommt den Carry-In der vorherigen Stufe
        .cout(internal_cout), // Jede Stufe gibt ihren eigenen Carry-Out aus
        .sum(sum)
    );

    assign cout = internal_cout;



endmodule

module adder1(input a,b,
input cin,
output cout,
output sum
);


assign {cout, sum} = a+b+cin;


endmodule


