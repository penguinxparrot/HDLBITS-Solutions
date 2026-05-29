module clock(
	input clk, 
	input load, 
	input [9:0] data, 
	output tc
);
    reg [9:0] internal_clk;
    always @ ( posedge clk) begin
        if ( load )
            internal_clk <= data;
        else if (internal_clk == 0)
            internal_clk = internal_clk;
        else
            internal_clk = internal_clk - 1;
    end
    assign tc = internal_clk == 0;

endmodule


