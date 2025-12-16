module main(
    input           sclk,
    input           rst_n,
    input [4:0]     date,
    output [9:0]    val
);

    reg [9:0] val;

    always @ (posedge sclk or negedge rst_n) begin
        val <= 1;
    end
endmodule