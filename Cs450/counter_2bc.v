module top_module(
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output [1:0] state
);
    reg [1:0] val;
    assign state = val;
    always @ ( posedge clk or posedge areset) begin 
        if ( areset ) 
            val <= 1'b1;
        else if ( train_valid ) 
            val <= (train_taken) ? (val < 3) ? (val+1) : val : (val<=1'b0) ? val : val-1;
        end

endmodule

