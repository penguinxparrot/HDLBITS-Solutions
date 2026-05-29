module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );

    genvar i; 
    wire [99:0] internal_cout;
    assign cout  = internal_cout[99];
    


    generate
        for ( i = 0; i < 100; i = i+1) begin
           bcd_fadd bcd(a[(i*4)+3'd3:(i*4)],
           b[(i*4)+3'd3 : (i*4)],
           (i==0) ? cin : internal_cout[i-1],
           internal_cout[i], 
           sum[(i*4)+3'd3 : (i*4)]
           ); 

        end
    endgenerate

    integer j;

endmodule


module bcd_fadd (
    input [3:0] a,
    input [3:0] b,
    input     cin,
    output   cout,
    output [3:0] sum );
    wire [4:0] temp;
    assign temp = a+b+cin;
    assign {cout, sum} = (temp > 5'd9) ? (temp + 5'd6)  : temp;

endmodule
 
