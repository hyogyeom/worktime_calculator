`timescale 1ns/1ps

module TB();
    reg           clk;
    reg           rst_n;
    reg  [7:0]    time_hour;
    reg  [5:0]    time_min;
    reg  [7:0]    my_hour;
    reg  [5:0]    my_min;
    reg  [5:0]    leave;
    reg  [5:0]    badminton;
    reg  [7:0]    start_hour;
    reg  [5:0]    start_min;
    wire [7:0]    left_hour;
    wire [5:0]    left_min;
    wire [7:0]    go_home_hour;
    wire [5:0]    go_home_min;

    TOP TOP(
        .clk            (clk),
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
    localparam time_day         = 1;
    localparam my_hour_data     = 7;
    localparam my_min_data      = 50;
    localparam leave_data       = 0;
    localparam badminton_data   = 0;

    localparam start_hour_data  = 0;
    localparam start_min_data   = 0;



    localparam time_hour_data = 8 * time_day;
    localparam time_min_data  = 0; 
    
    always #5 clk = !clk;

    initial begin
        clk         = 0;
        rst_n       = 0;
        time_hour   = 0;
        time_min    = 0;
        my_hour     = 0;
        my_min      = 0;
        leave       = 0;
        badminton   = 0;
        start_hour  = 0;
        start_min   = 0;
        #10

        rst_n       = 1;
        time_hour   = time_hour_data;
        time_min    = time_min_data;
        my_hour     = my_hour_data;
        my_min      = my_min_data;
        leave       = leave_data;
        badminton   = badminton_data;
        start_hour  = start_hour_data;
        start_min   = start_min_data;
        #500
        
        $finish();
    end

    initial begin
        $shm_open("waves.shm");
        $shm_probe(TB, "AS");
    end 
endmodule
