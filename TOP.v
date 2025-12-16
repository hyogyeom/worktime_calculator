`timescale 1ns/1ps

module TOP (
    input           clk,
    input           rst_n,
    input [7:0]     time_hour,
    input [5:0]     time_min,
    input [7:0]     my_hour,
    input [5:0]     my_min,
    input [5:0]     leave,
    input [5:0]     badminton,
    input [7:0]     start_hour,
    input [5:0]     start_min,
    output [7:0]    left_hour,
    output [5:0]    left_min,
    output [7:0]    go_home_hour,
    output [5:0]    go_home_min
);
    wire sclk;
    
    clk_gen clk_gen(
        .clk            (clk),
        .rst_n          (rst_n),
        .sclk           (sclk)
    );

    main main(
        .sclk           (sclk),
        .rst_n          (rst_n),
        .time_hour      (time_hour),
        .time_min       (time_min),
        .my_hour        (my_hour),
        .my_min         (my_min),
        .leave          (leave),
        .badminton      (badminton),
        .start_hour     (start_hour),
        .start_min      (start_min),
        .left_hour      (left_hour),
        .left_min       (left_min),
        .go_home_hour   (go_home_hour),
        .go_home_min    (go_home_min)
);
endmodule

