module mind (
    input   clk,
    input   reset,
    output  start,
    output  leave
);
    always @ (posedge clk or negedge reset) begin
        if(!reset) begin
            
        end
        else begin

        end
    end

endmodule