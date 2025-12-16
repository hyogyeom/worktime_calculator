module clk_gen (
    input   clk,
    input   rst_n,
    output  sclk
);
    reg         r_sclk;
    reg [1:0]   cnt;

    assign      sclk = r_sclk;

    always @ (posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            r_sclk  <= 0;
            cnt     <= 0;
        end
        else begin
            cnt     <= cnt + 1;
            r_sclk  <= !cnt[0];
        end
    end
endmodule