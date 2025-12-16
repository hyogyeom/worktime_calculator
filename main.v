module main(
    input           sclk,
    input           rst_n,
    input [7:0]     time_hour,
    input [5:0]     time_min,
    input [7:0]     my_hour,
    input [5:0]     my_min,
    input [5:0]     leave,
    input [5:0]     badminton,
    input [7:0]     start_hour,
    input [5:0]     start_min,
    output reg [7:0]    left_hour,
    output reg [5:0]    left_min,
    output reg [7:0]    go_home_hour,
    output reg [5:0]    go_home_min
);
    reg         done;
    reg [4:0]   state;

    always @ (posedge sclk or negedge rst_n) begin
        if(!rst_n) begin
            left_hour   <= 0;
            left_min    <= 0;
            state       <= 0;
            done        <= 0;
        end
        else begin
            case(state)
                0 : begin
                    if(done) begin
                        left_hour   <= 0;
                        left_min    <= 0;
                        // done        <= 0;
                        state       <= 0;
                    end
                    else begin
                        state       <= 1;
                    end
                end
               
                1 : begin
                    if(time_hour > my_hour + leave + badminton) begin
                        left_hour   <= time_hour - my_hour - leave - badminton- 1;
                        left_min    <= 60 - my_min;
                        state   <= 2;
                    end
                    else begin
                        left_hour   <= my_hour + leave + badminton  - time_hour;
                        left_min    <= my_min   - time_min;
                        state   <= 3;
                    end
                end




                2 : begin
                    if(start_min + left_min >= 60) begin
                        $display("1");
                        go_home_hour    <= start_hour + 10 + left_hour;
                        go_home_min     <= start_min + left_min - 60;
                    end
                    else begin
                        $display("2");
                        go_home_hour    <= start_hour + 9 + left_hour;
                        go_home_min     <= start_min + left_min;
                    end
                    
                    
                    state   <= 9;
                end




                3 : begin
                    if(start_min >= left_min) begin
                        $display("3");
                        go_home_hour    <= start_hour + 9 - left_hour;
                        go_home_min     <= start_min - left_min;
                    end
                    else begin
                        $display("4");
                        go_home_hour    <= start_hour + 8 - left_hour;
                        go_home_min     <= 60 + start_min - left_min;
                    end
                    state   <= 10;
                end





                9 : begin
                    $display("\n근무 시간   %d:%d",my_hour, my_min);
                    $display("배드민턴     %d:00",badminton);
                    $display("휴가         %d:00", leave);
                    $display("\n목표 시간   %d:00",time_hour);
                    $display("총 시간     %d:%d", my_hour + badminton + leave, my_min);
                    $display("필요 시간   %d:%d\n",left_hour, left_min);
                    $display("\n출근 시간       %d:%d", start_hour, start_min);
                    $display("퇴근 가능 시간  %d:%d\n", go_home_hour, go_home_min);
                    state   <= 11;
                end

                10 : begin
                    $display("\n근무 시간   %d:%d",my_hour, my_min);
                    $display("배드민턴     %d:00",badminton);
                    $display("휴가         %d:00", leave);
                    $display("\n총 시간     %d:%d", my_hour + badminton + leave, my_min);
                    $display("목표 시간   %d:00",time_hour);
                    $display("남은 시간   %d:%d\n",left_hour, left_min);
                    $display("\n출근 시간       %d:%d", start_hour, start_min);
                    $display("퇴근 가능 시간  %d:%d\n", go_home_hour, go_home_min);
                    state   <= 11;
                end
                11 : begin
                    done    <= 1;
                    state   <= 0;

                    
                end
            endcase
        end
    end
endmodule
