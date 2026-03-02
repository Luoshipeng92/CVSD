module alu #(
    parameter INST_W = 4,
    parameter INT_W  = 6,
    parameter FRAC_W = 10,
    parameter DATA_W = INT_W + FRAC_W
)(
    input                      i_clk,
    input                      i_rst_n,

    input                      i_in_valid,
    output                     o_busy,
    input         [INST_W-1:0] i_inst,
    input  signed [DATA_W-1:0] i_data_a,
    input  signed [DATA_W-1:0] i_data_b,

    output                     o_out_valid,
    output        [DATA_W-1:0] o_data
);

    localparam add  = 4'b0000;
    localparam sub  = 4'b0001;
    localparam mac  = 4'b0010;
    localparam tay  = 4'b0011; // taylor expansion
    localparam gray = 4'b0100;
    localparam lrcw = 4'b0101;
    localparam rr   = 4'b0110;
    localparam clz  = 4'b0111;
    localparam rev  = 4'b1000;
    localparam mat  = 4'b1001;

    reg [DATA_W-1:0] o_data_r, o_data_w;
    reg [DATA_W-1:0] o_temp;
    reg              o_out_valid_r, o_out_valid_w;
    reg              o_busy_r, o_busy_w;

    // for mac
    reg signed [35:0] accu_r, accu_w, mul_t;
    reg signed [25:0] mul_round; 
    //for taylor expansion
    reg signed [4*DATA_W-1:0] tay_3;
    reg signed [127:0] tay_sum, tay_1, tay_3_128, tay_5;
    reg signed [DATA_W-1:0] tay_round;
    // for lrcw
    reg [4:0]  cpop;
    // for rotate right
    reg [4:0]  shift;
    // for count leading zero
    integer  i;
    reg [4:0]  count;
    // for reverse match 4
    integer  j;
    // for matrix transpose
    reg [2:0]  cycle, cycle_mat;
    reg [1:0]  matrix[7:0][7:0];
    integer    row, col;

    assign o_data = o_data_r;
    assign o_out_valid = o_out_valid_r;
    assign o_busy = o_busy_r;
    // assign accu_w = accu;
    
    always@(*)begin
        if(i_in_valid)begin
            //default value
            accu_w = accu_r;
            o_busy_w = 1'b0;
            case(i_inst)
                add: begin //ok
                    o_data_w = i_data_a + i_data_b;
                    if(i_data_a[DATA_W-1] == i_data_b[DATA_W-1] && o_data_w[DATA_W-1] != i_data_a[DATA_W-1])begin
                        o_data_w = i_data_a[DATA_W-1] == 1'b0 ? 16'b0111_1111_1111_1111 : 16'b1000_0000_0000_0000;
                    end
                    else begin
                        o_data_w = i_data_a + i_data_b;
                    end
                    o_out_valid_w = 1'b1;
                end
                sub: begin //ok
                    o_data_w = i_data_a - i_data_b;
                    if(i_data_a[DATA_W-1] != i_data_b[DATA_W-1] && o_data_w[DATA_W-1] != i_data_a[DATA_W-1])begin
                        o_data_w = i_data_a[DATA_W-1] == 1'b0 ? 16'b0111_1111_1111_1111 : 16'b1000_0000_0000_0000;
                    end else begin
                        o_data_w = i_data_a - i_data_b;
                    end
                    o_out_valid_w = 1'b1;
                end
                mac: begin //ok
                    mul_t = i_data_a * i_data_b;// 36Q20
                    accu_w = (i_data_a * i_data_b) + accu_r;

                    // rounding
                    if(accu_w[FRAC_W-1:0] >= 10'b10_0000_0000)begin // > 0.5
                        mul_round = accu_w[35:FRAC_W] + 1;
                    end else begin
                        mul_round = accu_w[35:FRAC_W];
                    end
                    // saturation
                    if(mul_round[25:16] == 10'b00_0000_0000 || mul_round[25:16] == 10'b11_1111_1111)begin
                        o_data_w = mul_round[DATA_W-1:0];
                    end else begin
                        o_data_w = {mul_t[2*DATA_W-1],{15{!mul_t[2*DATA_W-1]}}};
                    end
                    o_out_valid_w = 1'b1;
                end
                tay: begin // ok
                    tay_1 = {{62{i_data_a[DATA_W-1]}}, i_data_a, {50{1'b0}}};
                    tay_3 = 16'sb0000_0000_1010_1011 * i_data_a * i_data_a * i_data_a; // 1/6 *(data_a)^3 (64Q40)
                    tay_3_128 = tay_3 <<< 20;
                    tay_5 = 16'sb0000_0000_0000_1001 * i_data_a * i_data_a * i_data_a * i_data_a * i_data_a; // 1/120*(data_a)^5 (96Q60)
                    tay_sum = tay_1 - tay_3_128 + tay_5;
                    if(tay_sum[5*FRAC_W-1:0] >= {1'b1, {49{1'b0}}})begin // >0.5
                        tay_round = tay_sum[5*FRAC_W+15:5*FRAC_W] + 16'b0000_0000_0000_0001;
                    end else begin
                        tay_round = tay_sum[5*FRAC_W+15:5*FRAC_W];
                    end
                    o_data_w = tay_round;
                    o_out_valid_w = 1'b1;
                end
                gray: begin //ok
                    o_data_w = i_data_a ^(i_data_a >> 1);
                    o_out_valid_w = 1'b1;
                end
                lrcw: begin //ok
                    cpop = i_data_a[15] + i_data_a[14] + i_data_a[13] + i_data_a[12] + i_data_a[11] + i_data_a[10] + i_data_a[9] + i_data_a[8] + i_data_a[7] + i_data_a[6] + i_data_a[5] + i_data_a[4] + i_data_a[3] + i_data_a[2] + i_data_a[1] + i_data_a[0];
                    case(cpop)
                        1: o_data_w  = {i_data_b[14:0], ~i_data_b[15]};
                        2: o_data_w  = {i_data_b[13:0], ~i_data_b[15:14]};
                        3: o_data_w  = {i_data_b[12:0], ~i_data_b[15:13]};
                        4: o_data_w  = {i_data_b[11:0], ~i_data_b[15:12]};
                        5: o_data_w  = {i_data_b[10:0], ~i_data_b[15:11]};
                        6: o_data_w  = {i_data_b[9:0], ~i_data_b[15:10]};
                        7: o_data_w  = {i_data_b[8:0], ~i_data_b[15:9]};
                        8: o_data_w  = {i_data_b[7:0], ~i_data_b[15:8]};
                        9: o_data_w  = {i_data_b[6:0], ~i_data_b[15:7]};
                        10: o_data_w = {i_data_b[5:0], ~i_data_b[15:6]};
                        11: o_data_w = {i_data_b[4:0], ~i_data_b[15:5]};
                        12: o_data_w = {i_data_b[3:0], ~i_data_b[15:4]};
                        13: o_data_w = {i_data_b[2:0], ~i_data_b[15:3]};
                        14: o_data_w = {i_data_b[1:0], ~i_data_b[15:2]};
                        15: o_data_w = {i_data_b[0], ~i_data_b[15:1]};
                        default: o_data_w = ~i_data_b;
                    endcase // cpop
                    o_out_valid_w = 1'b1;
                end
                rr: begin //ok
                    if(i_data_b[4:0] == 5'd0 || i_data_b[4:0] == 5'd16)begin
                        o_data_w = i_data_a;
                    end else begin
                        o_data_w = (i_data_a >> i_data_b[4:0]) |(i_data_a << (16 - i_data_b[4:0]));
                    end
                    o_out_valid_w = 1'b1;
                end
                clz: begin // ok
                    count = 5'd16;
                    for_loop: begin
                        for(i = DATA_W-1; i >= 0; i = i-1)begin
                            if(i_data_a[i])begin
                                count = 5'd15 - i;
                                disable for_loop;
                            end
                        end
                    end
                    o_data_w = count;
                    o_out_valid_w = 1'b1;
                end
                rev: begin //ok
                    o_data_w = 16'b0;
                    for(j = 0; j < DATA_W-3; j = j + 1)begin
                        o_data_w[j] = (i_data_a[j+3 -:4] == i_data_b[15-j -:4]) ? 1'b1 : 1'b0;
                    end
                    o_out_valid_w = 1'b1;
                end
                mat: begin
                    o_out_valid_w = 1'b0;
                    o_data_w = 16'b0;
                    o_busy_w = (cycle == 7) ? 1'b1 : 1'b0;
                end 
                default: begin
                    o_out_valid_w = 1'b0;
                    o_data_w = 16'b0;
                    o_busy_w = 1'b0;
                end
            endcase // inst       
        end else begin
            accu_w = 36'b0;
            if(o_busy)begin
                o_out_valid_w = 1'b1;
                o_busy_w = (cycle_mat == 7) ? 1'b0 : 1'b1;
                o_data_w = {matrix[cycle_mat][0],matrix[cycle_mat][1],
                            matrix[cycle_mat][2],matrix[cycle_mat][3],
                            matrix[cycle_mat][4],matrix[cycle_mat][5],
                            matrix[cycle_mat][6],matrix[cycle_mat][7]};
            end else begin // IDLE
                o_out_valid_w = 1'b0;
                o_busy_w = 1'b0;
                o_data_w = 16'b0;
            end
        end
    end
    // For matrix tanspose

    always @(posedge i_clk or negedge i_rst_n) begin
        if(!i_rst_n)begin
            for(row = 0; row < 8; row = row + 1)begin
                for(col = 0; col < 8; col = col + 1)begin
                    matrix[row][col] <= 2'b0;
                end
            end
        end else if(i_in_valid && i_inst == mat)begin
            for(row = 0; row < 8; row = row + 1)begin
                matrix[row][cycle] <= i_data_a[DATA_W-1-(2*row) -:2];
            end
        end else begin
            matrix <= matrix;
        end
    end

    always @(posedge i_clk or negedge i_rst_n) begin
        if(!i_rst_n) cycle <= 3'b0;
        else begin
            if(i_in_valid && i_inst == mat) cycle <= (cycle < 7) ? cycle + 1'b1 : cycle; //output時才將cycle設為0
            else if(o_busy) cycle <= 3'b0;
            else cycle <= cycle;
        end
    end

    always @(posedge i_clk or negedge i_rst_n) begin
        if(!i_rst_n) cycle_mat <= 3'b0;
        else begin
            if(o_busy) cycle_mat <= (cycle_mat < 7) ? cycle_mat + 1'b1 : 3'b0;
            else cycle_mat <= cycle_mat;
        end
    end

    // For mac
    always@(posedge i_clk or negedge i_rst_n)begin
        if (!i_rst_n) begin
            accu_r <= 36'b0;
        end else begin
            if(i_inst == mac && i_in_valid)begin
                accu_r <= accu_w;
            end
        end
    end


    always@(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            o_data_r  <= 16'b0;
            o_out_valid_r <= 1'b0;
            o_busy_r  <= 1'b0;
        end else begin
            o_data_r <= o_data_w;
            o_out_valid_r <= o_out_valid_w;
            o_busy_r  <= o_busy_w;
        end
    end
endmodule