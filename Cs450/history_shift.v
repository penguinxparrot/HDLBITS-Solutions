module top_module(
    input clk,
    input areset,

    input predict_valid,
    input predict_taken,
    output [31:0] predict_history,

    input train_mispredicted,
    input train_taken,
    input [31:0] train_history
);
    reg [31:0] history_count;
    assign predict_history = history_count;
    always @ ( posedge clk or posedge areset) begin
        if ( areset ) 
            history_count <= 0;
        else if ( train_mispredicted ) 
            history_count <= {train_history[30:0], train_taken};
        else if ( predict_valid ) 
            history_count <= {history_count[30:0], predict_taken}; 
        end
            


endmodule

