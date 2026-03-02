
module bch(
	input clk,
	input rstn,
	input mode,
	input [1:0] code,
	input set,
	input [63:0] idata,
	output ready,
	output finish,
	output [9:0] odata
);

function automatic [9:0] mul;
	input [9:0] a, b;
	input [1:0] code;

	reg h_10, h_9, h_8, h_7, h_6, h_5, h_4, h_3, h_2, h_1, h_0;
	reg k_14, k_13, k_12, k_11, k_10, k_9, k_8, k_7, k_6, k_5, k_4, k_3, k_2, k_1, k_0;
	reg m_18, m_17, m_16, m_15, m_14, m_13, m_12, m_11, m_10, m_9, m_8;

	// for (63, 51)
	h_10 = (a[5]&b[5]);
	h_9  = (a[5]&b[4]) ^ (a[4]&b[5]);
	h_8  = (a[5]&b[3]) ^ (a[4]&b[4]) ^ (a[3]&b[5]);
	h_7  = (a[5]&b[2]) ^ (a[4]&b[3]) ^ (a[3]&b[4]) ^ (a[2]&b[5]);
	h_6  = (a[5]&b[1]) ^ (a[4]&b[2]) ^ (a[3]&b[3]) ^ (a[2]&b[4]) ^ (a[1]&b[5]);
	h_5  = (a[5]&b[0]) ^ (a[4]&b[1]) ^ (a[3]&b[2]) ^ (a[2]&b[3]) ^ (a[1]&b[4]) ^ (a[0]&b[5]);
	h_4  = (a[4]&b[0]) ^ (a[3]&b[1]) ^ (a[2]&b[2]) ^ (a[1]&b[3]) ^ (a[0]&b[4]);
	h_3  = (a[3]&b[0]) ^ (a[2]&b[1]) ^ (a[1]&b[2]) ^ (a[0]&b[3]);
	h_2  = (a[2]&b[0]) ^ (a[1]&b[1]) ^ (a[0]&b[2]);
	h_1  = (a[1]&b[0]) ^ (a[0]&b[1]);
	h_0  = (a[0]&b[0]);

	// for (255, 239)
	k_14 =        (a[7]&b[7]);
	k_13 =        (a[7]&b[6]) ^ (a[6]&b[7]);
	k_12 =        (a[7]&b[5]) ^ (a[6]&b[6]) ^ (a[5]&b[7]);
	k_11 =        (a[7]&b[4]) ^ (a[6]&b[5]) ^ (a[5]&b[6]) ^ (a[4]&b[7]);
	k_10 = h_10 ^ (a[7]&b[3]) ^ (a[6]&b[4]) ^ (a[4]&b[6]) ^ (a[3]&b[7]);
	k_9  = h_9  ^ (a[7]&b[2]) ^ (a[6]&b[3]) ^ (a[3]&b[6]) ^ (a[2]&b[7]);
	k_8  = h_8  ^ (a[7]&b[1]) ^ (a[6]&b[2]) ^ (a[2]&b[6]) ^ (a[1]&b[7]);
	k_7  = h_7  ^ (a[7]&b[0]) ^ (a[6]&b[1]) ^ (a[1]&b[6]) ^ (a[0]&b[7]);
	k_6  = h_6  ^ (a[6]&b[0]) ^ (a[0]&b[6]);

	// for (1023, 983)
	m_18 = 	      (a[9]&b[9]);
	m_17 =        (a[9]&b[8]) ^ (a[8]&b[9]);
	m_16 =        (a[9]&b[7]) ^ (a[8]&b[8]) ^ (a[7]&b[9]);
	m_15 =        (a[9]&b[6]) ^ (a[8]&b[7]) ^ (a[7]&b[8]) ^ (a[6]&b[9]);
	m_14 = k_14 ^ (a[9]&b[5]) ^ (a[8]&b[6]) ^ (a[6]&b[8]) ^ (a[5]&b[9]);
	m_13 = k_13 ^ (a[9]&b[4]) ^ (a[8]&b[5]) ^ (a[5]&b[8]) ^ (a[4]&b[9]);
	m_12 = k_12 ^ (a[9]&b[3]) ^ (a[8]&b[4]) ^ (a[4]&b[8]) ^ (a[3]&b[9]);
	m_11 = k_11 ^ (a[9]&b[2]) ^ (a[8]&b[3]) ^ (a[3]&b[8]) ^ (a[2]&b[9]);
	m_10 = k_10 ^ (a[9]&b[1]) ^ (a[8]&b[2]) ^ (a[2]&b[8]) ^ (a[1]&b[9]);
	m_9  = k_9  ^ (a[9]&b[0]) ^ (a[8]&b[1]) ^ (a[1]&b[8]) ^ (a[0]&b[9]);
	m_8  = k_8  ^ (a[8]&b[0]) ^ (a[0]&b[8]);

	mul[9] = m_9 ^ m_16;
	mul[8] = m_8 ^ m_15 ^ m_18;
	if (code == 2'd3) begin
		mul[7] = k_7 ^ m_14 ^ m_17;
		mul[6] = k_6 ^ m_13 ^ m_16;
		mul[5] = h_5 ^ m_12 ^ m_15;
		mul[4] = h_4 ^ m_11 ^ m_14 ^ m_18;
		mul[3] = h_3 ^ m_10 ^ m_13 ^ m_17;
		mul[2] = h_2        ^ m_12;
		mul[1] = h_1        ^ m_11 ^ m_18;
		mul[0] = h_0        ^ m_10 ^ m_17;
	end
	else if (code == 2'd2) begin
		mul[7] = k_7 ^ k_11 ^ k_12 ^ k_13;
		mul[6] = k_6 ^ k_10 ^ k_11 ^ k_12;
		mul[5] = h_5 ^ k_9 ^ k_10 ^ k_11;
		mul[4] = h_4 ^ k_8 ^ k_9 ^ k_10 ^ k_14;
		mul[3] = h_3 ^ k_8 ^ k_9 ^ k_11 ^ k_12;
		mul[2] = h_2 ^ k_8 ^ k_10 ^ k_12 ^ k_13;
		mul[1] = h_1 ^ k_9 ^ k_13 ^ k_14;
		mul[0] = h_0 ^ k_8 ^ k_12 ^ k_13 ^ k_14;
	end
	else begin
		mul[7] = 1'b0;
		mul[6] = 1'b0;
		mul[5] = h_5 ^ h_10;
		mul[4] = h_4 ^ h_9 ^ h_10;
		mul[3] = h_3 ^ h_8 ^ h_9;
		mul[2] = h_2 ^ h_7 ^ h_8;
		mul[1] = h_1 ^ h_6 ^ h_7;
		mul[0] = h_0 ^ h_6;
	end
endfunction

// concat four output in one: min0, min1, idx0, idx1
// length: 7+7+3+3 = 20

function automatic [19:0] min_2;

	input [6:0] x_0, x_1, x_2, x_3, x_4, x_5, x_6, x_7;

	reg rslt_1_1, rslt_1_2, rslt_1_3, rslt_1_4;
	reg rslt_2_1, rslt_2_2; //, rslt_2_3, rslt_2_4;
	reg rslt_3_1, rslt_4, rslt_5; //, rslt_3_2, rslt_3_3

    reg [6:0] win_1_1, lose_1_1;
    reg [6:0] win_1_2, lose_1_2;
    reg [6:0] win_1_3, lose_1_3;
    reg [6:0] win_1_4, lose_1_4;
	reg [2:0] win_1_1_idx, lose_1_1_idx;
    reg [2:0] win_1_2_idx, lose_1_2_idx;
    reg [2:0] win_1_3_idx, lose_1_3_idx;
    reg [2:0] win_1_4_idx, lose_1_4_idx;

    reg [6:0] win_2_1, lose_2_1;
    reg [6:0] win_2_2, lose_2_2;
	reg [2:0] win_2_1_idx, lose_2_1_idx;
    reg [2:0] win_2_2_idx, lose_2_2_idx;

	reg [6:0] lose_3_1;
	reg [2:0] lose_3_1_idx;

	reg [6:0] repe_1, repe_2; 
	reg [2:0] repe_1_idx, repe_2_idx;
	
	reg [6:0] win_4;
	reg [2:0] win_4_idx;

	reg [6:0] min0, min1;
	reg [2:0] idx0, idx1;

	rslt_1_1 = x_0 < x_1;
	rslt_1_2 = x_2 < x_3;
	rslt_1_3 = x_4 < x_5;
	rslt_1_4 = x_6 < x_7;

	win_1_1  = rslt_1_1 ? x_0 : x_1;
	lose_1_1 = rslt_1_1 ? x_1 : x_0;
	win_1_2  = rslt_1_2 ? x_2 : x_3;
	lose_1_2 = rslt_1_2 ? x_3 : x_2;
	win_1_3  = rslt_1_3 ? x_4 : x_5;
	lose_1_3 = rslt_1_3 ? x_5 : x_4;
	win_1_4  = rslt_1_4 ? x_6 : x_7;
	lose_1_4 = rslt_1_4 ? x_7 : x_6;

	win_1_1_idx  = rslt_1_1 ? 3'd0 : 3'd1;
	lose_1_1_idx = rslt_1_1 ? 3'd1 : 3'd0;
	win_1_2_idx  = rslt_1_2 ? 3'd2 : 3'd3;
	lose_1_2_idx = rslt_1_2 ? 3'd3 : 3'd2;
	win_1_3_idx  = rslt_1_3 ? 3'd4 : 3'd5;
	lose_1_3_idx = rslt_1_3 ? 3'd5 : 3'd4;
	win_1_4_idx  = rslt_1_4 ? 3'd6 : 3'd7;
	lose_1_4_idx = rslt_1_4 ? 3'd7 : 3'd6;

	rslt_2_1 = win_1_1 < win_1_2;
	rslt_2_2 = win_1_3 < win_1_4;

	win_2_1  = rslt_2_1 ? win_1_1 : win_1_2;
	lose_2_1 = rslt_2_1 ? win_1_2 : win_1_1;
	win_2_2  = rslt_2_2 ? win_1_3 : win_1_4;
	lose_2_2 = rslt_2_2 ? win_1_4 : win_1_3;

	win_2_1_idx  = rslt_2_1 ? win_1_1_idx : win_1_2_idx;
	lose_2_1_idx = rslt_2_1 ? win_1_2_idx : win_1_1_idx;
	win_2_2_idx  = rslt_2_2 ? win_1_3_idx : win_1_4_idx;
	lose_2_2_idx = rslt_2_2 ? win_1_4_idx : win_1_3_idx;

	rslt_3_1 = win_2_1 < win_2_2;

	min0     = rslt_3_1 ? win_2_1 : win_2_2;
	lose_3_1 = rslt_3_1 ? win_2_2 : win_2_1;

	idx0         = rslt_3_1 ? win_2_1_idx : win_2_2_idx;
	lose_3_1_idx = rslt_3_1 ? win_2_2_idx : win_2_1_idx;
	
	repe_1     = rslt_3_1 ? lose_2_1 : lose_2_2;
	repe_1_idx = rslt_3_1 ? lose_2_1_idx : lose_2_2_idx;
	repe_2     = rslt_3_1 ? (rslt_2_1 ? lose_1_1 : lose_1_2) : (rslt_2_2 ? lose_1_3 : lose_1_4);
	repe_2_idx = rslt_3_1 ? (rslt_2_1 ? lose_1_1_idx : lose_1_2_idx) : (rslt_2_2 ? lose_1_3_idx : lose_1_4_idx);

	rslt_4    = lose_3_1 < repe_1;
	win_4     = rslt_4 ? lose_3_1 : repe_1;
	win_4_idx = rslt_4 ? lose_3_1_idx : repe_1_idx;

	rslt_5   = win_4 < repe_2;
	min1    = rslt_5 ? win_4 : repe_2;
	idx1    = rslt_5 ? win_4_idx : repe_2_idx;

	min_2 = {min0, min1, idx0, idx1};

endfunction

// Declaration

reg [9:0] odata_r, odata_w;
reg       finish_r, finish_w;

typedef enum logic [3:0] {
    setting, get_input_stage1, get_input_stage2, get_input_stage3, cal_param, solve_x, output_res, cal_best_result, store_errors, sort_result, sort_result_2, output_res_soft
} State;

integer i, j, p;

//==================================================================================================================================================
reg  [63:0] idata_r;
wire [10:0] length;
reg         mode_w, mode_r;
reg  [1:0]  code_w, code_r;

State      cur_state, next_state;
reg  [9:0] counter_r, counter_w;
reg  [9:0] shift;

reg  [7:0] r_hard[3:0]; // r_hard_w;
reg  [9:0] s1_r[3:0], s1_w[3:0], s3_r[3:0], s3_w[3:0];
reg  [9:0] s5_r[3:0], s5_w[3:0], s7_r[3:0], s7_w[3:0];
wire [9:0] s1[3:0], s2[3:0], s3[3:0], s4[3:0];
wire [9:0] s5[3:0], s6[3:0], s7[3:0], s8[3:0];

reg  [9:0] R0_r[3:0], R0_w[3:0], R1_r[3:0], R1_w[3:0], R2_r[3:0], R2_w[3:0], R3_r[3:0], R3_w[3:0], R4_r[3:0], R4_w[3:0], R5_r[3:0], R5_w[3:0];
reg  [9:0] a_n1, a_n2, a_n3, a_n4;
reg  [9:0] x_1_r[3:0], x_1_w[3:0], x_2_r[3:0], x_2_w[3:0], x_3_r[3:0], x_3_w[3:0], x_4_r[3:0], x_4_w[3:0];
reg  [9:0] mask, poly_sum[3:0];
reg  [2:0] find_count_r[3:0], find_count_w[3:0];
reg  [9:0] ans_1_r[3:0], ans_1_w[3:0], ans_2_r[3:0], ans_2_w[3:0], ans_3_r[3:0], ans_3_w[3:0], ans_4_r[3:0], ans_4_w[3:0];
// reg  [6:0] ans_1_llr_r[0:3], ans_1_llr_w[0:3], ans_2_llr_r[0:3], ans_2_llr_w[0:3];
// reg  [6:0] ans_3_llr_r[0:3], ans_3_llr_w[0:3], ans_4_llr_r[0:3], ans_4_llr_w[0:3];
reg  [7:0] ans_1_2_llr_r[0:3], ans_1_2_llr_w[0:3], ans_3_4_llr_r[0:3], ans_3_4_llr_w[0:3];
// reg  [8:0] ans_1t4_llr[0:3];
reg  [6:0] global_idx0_llr_r, global_idx0_llr_w, global_idx1_llr_r, global_idx1_llr_w; 

reg  [6:0] global_min0_r, global_min1_r;
reg  [6:0] global_min0_w, global_min1_w;
reg  [9:0] global_idx0_r, global_idx1_r;
reg  [9:0] global_idx0_w, global_idx1_w;
reg  [6:0] local_min0, local_min1, local_min0_w, local_min1_w, local_min0_r, local_min1_r;
reg  [2:0] local_idx0, local_idx1, local_idx0_w, local_idx1_w, local_idx0_r, local_idx1_r;
reg  [9:0] local_to_global_idx0, local_to_global_idx1;
wire       bit_in_this_block_0;
wire       bit_in_this_block_1; 
reg  [1:0] syndrome_source [3:0];

wire find_result_0, find_result_1, find_result_2, find_result_3;
// wire decode_failed_0, decode_failed_1, decode_failed_2, decode_failed_3;
wire decode_failed[3:0];

// reg  [7:0] abs_llr_temp;
reg  [6:0] abs_llr [0:7];
reg  [6:0] llr_buf [0:1023]; // change
// reg signed [18:0] base_score_w, base_score_r;
reg  [9:0] score[3:0];
reg  [9:0] best_score;
reg  [1:0] best_p_w, best_p_r;
reg  [9:0] err_buf_w[5:0], err_buf_r[5:0], tmp;
reg  [2:0] err_cnt_w, err_cnt_r; // 最多6個

// Conbinaitional 
assign length = code_r == 2'd3 ? 11'd1024 : (code_r == 2'd2 ? 11'd256 : 11'd64);
// Note: code = 1: length =   64 =       1_000000
//       code = 2: length =  256 =    1_00_000000
//       code = 3: length = 1024 = 1_00_00_000000
assign odata = odata_r;
assign finish = finish_r;
assign ready = cur_state == get_input_stage1;
assign bit_in_this_block_0 = (global_idx0_r < length - 8 * counter_r) && (global_idx0_r >= length - 8 * (counter_r + 1));  // change
assign bit_in_this_block_1 = (global_idx1_r < length - 8 * counter_r) && (global_idx1_r >= length - 8 * (counter_r + 1));
// assign bit_in_this_block_0 = (global_idx0_r[9:3] < length[10:3] - counter_r) && (global_idx0_r[9:3] >= length[10:3] - (counter_r + 1));  // change
// assign bit_in_this_block_1 = (global_idx1_r[9:3] < length[10:3] - counter_r) && (global_idx1_r[9:3] >= length[10:3] - (counter_r + 1));

assign find_result_0 = code_r == 2'd3 ? (find_count_r[0] == 3'b0 && s1[0] == 0 && s3[0] == 0 && s5[0] == 0 && s7[0] == 0) :(find_count_r[0] == 3'b0 && s1[0] == 0 && s3[0] == 0);
assign find_result_1 = code_r == 2'd3 ? (find_count_r[1] == 3'b0 && s1[1] == 0 && s3[1] == 0 && s5[1] == 0 && s7[1] == 0) :(find_count_r[1] == 3'b0 && s1[1] == 0 && s3[1] == 0);
assign find_result_2 = code_r == 2'd3 ? (find_count_r[2] == 3'b0 && s1[2] == 0 && s3[2] == 0 && s5[2] == 0 && s7[2] == 0) :(find_count_r[2] == 3'b0 && s1[2] == 0 && s3[2] == 0);
assign find_result_3 = code_r == 2'd3 ? (find_count_r[3] == 3'b0 && s1[3] == 0 && s3[3] == 0 && s5[3] == 0 && s7[3] == 0) :(find_count_r[3] == 3'b0 && s1[3] == 0 && s3[3] == 0);

// assign decode_failed_0 = code_r == 2'd3 ? (find_count_r[0] == 3'b0 && s1[0] != 0 && s3[0] != 0 && s5[0] != 0 && s7[0] != 0) :(find_count_r[0] == 3'b0 && s1[0] != 0 && s3[0] != 0);
// assign decode_failed_1 = code_r == 2'd3 ? (find_count_r[1] == 3'b0 && s1[1] != 0 && s3[1] != 0 && s5[1] != 0 && s7[1] != 0) :(find_count_r[1] == 3'b0 && s1[1] != 0 && s3[1] != 0);
// assign decode_failed_2 = code_r == 2'd3 ? (find_count_r[2] == 3'b0 && s1[2] != 0 && s3[2] != 0 && s5[2] != 0 && s7[2] != 0) :(find_count_r[2] == 3'b0 && s1[2] != 0 && s3[2] != 0);
// assign decode_failed_3 = code_r == 2'd3 ? (find_count_r[3] == 3'b0 && s1[3] != 0 && s3[3] != 0 && s5[3] != 0 && s7[3] != 0) :(find_count_r[3] == 3'b0 && s1[3] != 0 && s3[3] != 0);

assign decode_failed[0] = (x_4_r[0] != 10'd0 ? find_count_r[0] != 3'd4 : (x_3_r[0] != 10'd0 ? find_count_r[0] != 3'd3 :(x_2_r[0] != 10'd0 ? find_count_r[0] != 3'd2 :(x_1_r[0] != 10'd0 ? find_count_r[0] != 3'd1 :(find_count_r[0] != 3'd0 )))));
assign decode_failed[1] = (x_4_r[1] != 10'd0 ? find_count_r[1] != 3'd4 : (x_3_r[1] != 10'd0 ? find_count_r[1] != 3'd3 :(x_2_r[1] != 10'd0 ? find_count_r[1] != 3'd2 :(x_1_r[1] != 10'd0 ? find_count_r[1] != 3'd1 :(find_count_r[1] != 3'd0 )))));
assign decode_failed[2] = (x_4_r[2] != 10'd0 ? find_count_r[2] != 3'd4 : (x_3_r[2] != 10'd0 ? find_count_r[2] != 3'd3 :(x_2_r[2] != 10'd0 ? find_count_r[2] != 3'd2 :(x_1_r[2] != 10'd0 ? find_count_r[2] != 3'd1 :(find_count_r[2] != 3'd0 )))));
assign decode_failed[3] = (x_4_r[3] != 10'd0 ? find_count_r[3] != 3'd4 : (x_3_r[3] != 10'd0 ? find_count_r[3] != 3'd3 :(x_2_r[3] != 10'd0 ? find_count_r[3] != 3'd2 :(x_1_r[3] != 10'd0 ? find_count_r[3] != 3'd1 :(find_count_r[3] != 3'd0 )))));
//==========================================================================  soft decision(p=2) ================================================================================================
assign s1[0] = s1_r[0];
assign s3[0] = code_r == 2'd3 ? 
			{s3_r[0][3], s3_r[0][6] ^ s3_r[0][5], s3_r[0][9] ^ s3_r[0][7], s3_r[0][9] ^ s3_r[0][2], s3_r[0][5] ^ s3_r[0][4],
      			s3_r[0][8] ^ s3_r[0][6], s3_r[0][9] ^ s3_r[0][8] ^ s3_r[0][1], s3_r[0][4], s3_r[0][7] ^ s3_r[0][6], s3_r[0][8] ^ s3_r[0][0]}
			: (code_r == 2'd2 ? 
			{s3_r[0][4], s3_r[0][7] ^ s3_r[0][4] ^ s3_r[0][2], s3_r[0][7] ^ s3_r[0][6] ^ s3_r[0][5] ^ s3_r[0][4], s3_r[0][7] ^ s3_r[0][3], 
		      s3_r[0][6] ^ s3_r[0][4] ^ s3_r[0][3] ^ s3_r[0][1], s3_r[0][7] ^ s3_r[0][6] ^ s3_r[0][5] ^ s3_r[0][4], s3_r[0][5] ^ s3_r[0][3], s3_r[0][7] ^ s3_r[0][6] ^ s3_r[0][4] ^ s3_r[0][0]}
			: {s3_r[0][5], s3_r[0][3], s3_r[0][5] ^ s3_r[0][3] ^ s3_r[0][1], s3_r[0][4], s3_r[0][2], s3_r[0][4] ^ s3_r[0][2] ^ s3_r[0][0]});

assign s5[0] = {s5_r[0][6], s5_r[0][7] ^ s5_r[0][3], s5_r[0][9] ^ s5_r[0][7], s5_r[0][6] ^ s5_r[0][4], s5_r[0][9] ^ s5_r[0][8] ^ s5_r[0][7] ^ s5_r[0][5] ^ s5_r[0][3] ^ s5_r[0][1],
      			s5_r[0][5], s5_r[0][9] ^ s5_r[0][6] ^ s5_r[0][2], s5_r[0][8], s5_r[0][7] ^ s5_r[0][5], s5_r[0][9] ^ s5_r[0][8] ^ s5_r[0][6] ^ s5_r[0][4] ^ s5_r[0][2] ^ s5_r[0][0]};
assign s7[0] = {s7_r[0][9] ^ s7_r[0][8] ^ s7_r[0][7], s7_r[0][9] ^ s7_r[0][8] ^ s7_r[0][5] ^ s7_r[0][4], 
				s7_r[0][9] ^ s7_r[0][8] ^ s7_r[0][7] ^ s7_r[0][6] ^ s7_r[0][5] ^ s7_r[0][4] ^ s7_r[0][3] ^ s7_r[0][2] ^ s7_r[0][1], s7_r[0][8], s7_r[0][9] ^ s7_r[0][5],
				s7_r[0][8] ^ s7_r[0][6] ^ s7_r[0][4] ^ s7_r[0][2], s7_r[0][9], s7_r[0][6], s7_r[0][9] ^ s7_r[0][7] ^ s7_r[0][5] ^ s7_r[0][3], s7_r[0][0]};

assign s1[1] = s1_r[1];
assign s3[1] = code_r == 2'd3 ? 
			{s3_r[1][3], s3_r[1][6] ^ s3_r[1][5], s3_r[1][9] ^ s3_r[1][7], s3_r[1][9] ^ s3_r[1][2], s3_r[1][5] ^ s3_r[1][4],
      			s3_r[1][8] ^ s3_r[1][6], s3_r[1][9] ^ s3_r[1][8] ^ s3_r[1][1], s3_r[1][4], s3_r[1][7] ^ s3_r[1][6], s3_r[1][8] ^ s3_r[1][0]}
			: (code_r == 2'd2 ? 
			{s3_r[1][4], s3_r[1][7] ^ s3_r[1][4] ^ s3_r[1][2], s3_r[1][7] ^ s3_r[1][6] ^ s3_r[1][5] ^ s3_r[1][4], s3_r[1][7] ^ s3_r[1][3], 
		      s3_r[1][6] ^ s3_r[1][4] ^ s3_r[1][3] ^ s3_r[1][1], s3_r[1][7] ^ s3_r[1][6] ^ s3_r[1][5] ^ s3_r[1][4], s3_r[1][5] ^ s3_r[1][3], s3_r[1][7] ^ s3_r[1][6] ^ s3_r[1][4] ^ s3_r[1][0]}
			: {s3_r[1][5], s3_r[1][3], s3_r[1][5] ^ s3_r[1][3] ^ s3_r[1][1], s3_r[1][4], s3_r[1][2], s3_r[1][4] ^ s3_r[1][2] ^ s3_r[1][0]});

assign s5[1] = {s5_r[1][6], s5_r[1][7] ^ s5_r[1][3], s5_r[1][9] ^ s5_r[1][7], s5_r[1][6] ^ s5_r[1][4], s5_r[1][9] ^ s5_r[1][8] ^ s5_r[1][7] ^ s5_r[1][5] ^ s5_r[1][3] ^ s5_r[1][1],
      			s5_r[1][5], s5_r[1][9] ^ s5_r[1][6] ^ s5_r[1][2], s5_r[1][8], s5_r[1][7] ^ s5_r[1][5], s5_r[1][9] ^ s5_r[1][8] ^ s5_r[1][6] ^ s5_r[1][4] ^ s5_r[1][2] ^ s5_r[1][0]};
assign s7[1] = {s7_r[1][9] ^ s7_r[1][8] ^ s7_r[1][7], s7_r[1][9] ^ s7_r[1][8] ^ s7_r[1][5] ^ s7_r[1][4], 
				s7_r[1][9] ^ s7_r[1][8] ^ s7_r[1][7] ^ s7_r[1][6] ^ s7_r[1][5] ^ s7_r[1][4] ^ s7_r[1][3] ^ s7_r[1][2] ^ s7_r[1][1], s7_r[1][8], s7_r[1][9] ^ s7_r[1][5],
				s7_r[1][8] ^ s7_r[1][6] ^ s7_r[1][4] ^ s7_r[1][2], s7_r[1][9], s7_r[1][6], s7_r[1][9] ^ s7_r[1][7] ^ s7_r[1][5] ^ s7_r[1][3], s7_r[1][0]};

assign s1[2] = s1_r[2];
assign s3[2] = code_r == 2'd3 ? 
			{s3_r[2][3], s3_r[2][6] ^ s3_r[2][5], s3_r[2][9] ^ s3_r[2][7], s3_r[2][9] ^ s3_r[2][2], s3_r[2][5] ^ s3_r[2][4],
      			s3_r[2][8] ^ s3_r[2][6], s3_r[2][9] ^ s3_r[2][8] ^ s3_r[2][1], s3_r[2][4], s3_r[2][7] ^ s3_r[2][6], s3_r[2][8] ^ s3_r[2][0]}
			: (code_r == 2'd2 ? 
			{s3_r[2][4], s3_r[2][7] ^ s3_r[2][4] ^ s3_r[2][2], s3_r[2][7] ^ s3_r[2][6] ^ s3_r[2][5] ^ s3_r[2][4], s3_r[2][7] ^ s3_r[2][3], 
		      s3_r[2][6] ^ s3_r[2][4] ^ s3_r[2][3] ^ s3_r[2][1], s3_r[2][7] ^ s3_r[2][6] ^ s3_r[2][5] ^ s3_r[2][4], s3_r[2][5] ^ s3_r[2][3], s3_r[2][7] ^ s3_r[2][6] ^ s3_r[2][4] ^ s3_r[2][0]}
			: {s3_r[2][5], s3_r[2][3], s3_r[2][5] ^ s3_r[2][3] ^ s3_r[2][1], s3_r[2][4], s3_r[2][2], s3_r[2][4] ^ s3_r[2][2] ^ s3_r[2][0]});

assign s5[2] = {s5_r[2][6], s5_r[2][7] ^ s5_r[2][3], s5_r[2][9] ^ s5_r[2][7], s5_r[2][6] ^ s5_r[2][4], s5_r[2][9] ^ s5_r[2][8] ^ s5_r[2][7] ^ s5_r[2][5] ^ s5_r[2][3] ^ s5_r[2][1],
      			s5_r[2][5], s5_r[2][9] ^ s5_r[2][6] ^ s5_r[2][2], s5_r[2][8], s5_r[2][7] ^ s5_r[2][5], s5_r[2][9] ^ s5_r[2][8] ^ s5_r[2][6] ^ s5_r[2][4] ^ s5_r[2][2] ^ s5_r[2][0]};
assign s7[2] = {s7_r[2][9] ^ s7_r[2][8] ^ s7_r[2][7], s7_r[2][9] ^ s7_r[2][8] ^ s7_r[2][5] ^ s7_r[2][4], 
				s7_r[2][9] ^ s7_r[2][8] ^ s7_r[2][7] ^ s7_r[2][6] ^ s7_r[2][5] ^ s7_r[2][4] ^ s7_r[2][3] ^ s7_r[2][2] ^ s7_r[2][1], s7_r[2][8], s7_r[2][9] ^ s7_r[2][5],
				s7_r[2][8] ^ s7_r[2][6] ^ s7_r[2][4] ^ s7_r[2][2], s7_r[2][9], s7_r[2][6], s7_r[2][9] ^ s7_r[2][7] ^ s7_r[2][5] ^ s7_r[2][3], s7_r[2][0]};

assign s1[3] = s1_r[3];
assign s3[3] = code_r == 2'd3 ? 
			{s3_r[3][3], s3_r[3][6] ^ s3_r[3][5], s3_r[3][9] ^ s3_r[3][7], s3_r[3][9] ^ s3_r[3][2], s3_r[3][5] ^ s3_r[3][4],
      			s3_r[3][8] ^ s3_r[3][6], s3_r[3][9] ^ s3_r[3][8] ^ s3_r[3][1], s3_r[3][4], s3_r[3][7] ^ s3_r[3][6], s3_r[3][8] ^ s3_r[3][0]}
			: (code_r == 2'd2 ? 
			{s3_r[3][4], s3_r[3][7] ^ s3_r[3][4] ^ s3_r[3][2], s3_r[3][7] ^ s3_r[3][6] ^ s3_r[3][5] ^ s3_r[3][4], s3_r[3][7] ^ s3_r[3][3], 
		      s3_r[3][6] ^ s3_r[3][4] ^ s3_r[3][3] ^ s3_r[3][1], s3_r[3][7] ^ s3_r[3][6] ^ s3_r[3][5] ^ s3_r[3][4], s3_r[3][5] ^ s3_r[3][3], s3_r[3][7] ^ s3_r[3][6] ^ s3_r[3][4] ^ s3_r[3][0]}
			: {s3_r[3][5], s3_r[3][3], s3_r[3][5] ^ s3_r[3][3] ^ s3_r[3][1], s3_r[3][4], s3_r[3][2], s3_r[3][4] ^ s3_r[3][2] ^ s3_r[3][0]});

assign s5[3] = {s5_r[3][6], s5_r[3][7] ^ s5_r[3][3], s5_r[3][9] ^ s5_r[3][7], s5_r[3][6] ^ s5_r[3][4], s5_r[3][9] ^ s5_r[3][8] ^ s5_r[3][7] ^ s5_r[3][5] ^ s5_r[3][3] ^ s5_r[3][1],
      			s5_r[3][5], s5_r[3][9] ^ s5_r[3][6] ^ s5_r[3][2], s5_r[3][8], s5_r[3][7] ^ s5_r[3][5], s5_r[3][9] ^ s5_r[3][8] ^ s5_r[3][6] ^ s5_r[3][4] ^ s5_r[3][2] ^ s5_r[3][0]};
assign s7[3] = {s7_r[3][9] ^ s7_r[3][8] ^ s7_r[3][7], s7_r[3][9] ^ s7_r[3][8] ^ s7_r[3][5] ^ s7_r[3][4], 
				s7_r[3][9] ^ s7_r[3][8] ^ s7_r[3][7] ^ s7_r[3][6] ^ s7_r[3][5] ^ s7_r[3][4] ^ s7_r[3][3] ^ s7_r[3][2] ^ s7_r[3][1], s7_r[3][8], s7_r[3][9] ^ s7_r[3][5],
				s7_r[3][8] ^ s7_r[3][6] ^ s7_r[3][4] ^ s7_r[3][2], s7_r[3][9], s7_r[3][6], s7_r[3][9] ^ s7_r[3][7] ^ s7_r[3][5] ^ s7_r[3][3], s7_r[3][0]};
//==============================================================================================================================================================================================

wire [9:0] mul_out[3:0];
reg  [9:0] mul_in_a[3:0], mul_in_b[3:0];

assign mul_out[0] = mul(mul_in_a[0], mul_in_b[0], code_r);
assign mul_out[1] = mul(mul_in_a[1], mul_in_b[1], code_r);
assign mul_out[2] = mul(mul_in_a[2], mul_in_b[2], code_r);
assign mul_out[3] = mul(mul_in_a[3], mul_in_b[3], code_r);


// mul input
always @(*) begin
	for(p = 0; p < 4; p++) begin
		mul_in_a[p] = 10'b0;
		mul_in_b[p] = 10'b0;
		case(counter_r[5:0])
		6'd0: begin
			mul_in_a[p] = s1_r[p];
			mul_in_b[p] = s1_r[p];
		end
		6'd1: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = s1_r[p];
		end
		6'd2: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = s1_r[p];
		end
		6'd3: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R2_r[p];
		end
		6'd4: begin
			mul_in_a[p] = R2_r[p];
			mul_in_b[p] = R2_r[p];
		end
		6'd5: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd6: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd7: begin
			mul_in_a[p] = R1_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd8: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd9: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd10: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd11: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd12: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = s1_r[p];
		end
		6'd13: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd14: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R3_r[p];
		end
		6'd15: begin
			mul_in_a[p] = R5_r[p];
			mul_in_b[p] = s3[p];
		end
		6'd16: begin
			mul_in_a[p] = R2_r[p];
			mul_in_b[p] = s1_r[p];
		end
		6'd17: begin
			mul_in_a[p] = R3_r[p];
			mul_in_b[p] = R3_r[p];
		end
		6'd18: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R3_r[p];
		end
		6'd19: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R3_r[p];
		end
		6'd20: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd21: begin
			mul_in_a[p] = R1_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd22: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd23: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd24: begin
			mul_in_a[p] = R1_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd25: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd26: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd27: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd28: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd29: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R3_r[p];
		end
		6'd30: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd31: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R4_r[p];
		end
		6'd32: begin
			mul_in_a[p] = s3[p];
			mul_in_b[p] = s3[p];
		end
		6'd33: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = s1_r[p];
		end
		6'd34: begin
			mul_in_a[p] = R2_r[p];
			mul_in_b[p] = R3_r[p];
		end
		6'd35: begin
			mul_in_a[p] = s3_r[p];
			mul_in_b[p] = s5[p];
		end
		6'd36: begin
			mul_in_a[p] = R4_r[p];
			mul_in_b[p] = R4_r[p];
		end
		6'd37: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R4_r[p];
		end
		6'd38: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R4_r[p];
		end
		6'd39: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd40: begin
			mul_in_a[p] = R1_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd41: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd42: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd43: begin
			mul_in_a[p] = R1_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd44: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd45: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd46: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd47: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R1_r[p];
		end
		6'd48: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R4_r[p];
		end
		6'd49: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R0_r[p];
		end
		6'd50: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R2_r[p];
		end
		6'd51: begin
			mul_in_a[p] = R0_r[p];
			mul_in_b[p] = R5_r[p];
		end
		6'd52: begin
			mul_in_a[p] = R1_r[p];
			mul_in_b[p] = s1_r[p];
		end
		default: begin
			mul_in_a[p] = 10'b0;
			mul_in_b[p] = 10'b0;
		end
		endcase
	end
end 

always @(*) begin
	mode_w = mode_r;
	code_w = code_r;
	if (set) begin
		mode_w = mode;
		code_w = code;
	end
end


// FSM
always @(*) begin
	next_state = cur_state;
	// $monitor("%t state=%d counter=%d", $time, cur_state, counter_r);
	case(cur_state)
		setting: begin // Waiting to get set
			if (set) begin
				next_state = get_input_stage1;
			end
			else
				next_state = setting;
		end

		get_input_stage1: begin
			// if (counter_r[6:0] == (code == 2'd3 ? 7'd127 : (code == 2'd2 ? 7'd31 : 7'd7)))
			// 	next_state = cal_param;
			// else
			next_state = get_input_stage2;
		end
		get_input_stage2: begin
			next_state = get_input_stage3;
		end

		get_input_stage3: begin
			if (counter_r == (code_r == 2'd3 ? 10'd127 : (code_r == 2'd2 ? 10'd31 : 10'd7)))
				next_state = cal_param;
			else
				next_state = get_input_stage1;
		end				

		cal_param:
			if (counter_r == (code_r == 2'd3 ? 10'd52 : 10'd14))
				next_state = solve_x;
			else
				next_state = cal_param;

		solve_x: begin
			if (counter_r == (code_r == 2'd3 ? 10'd1022 : (code_r == 2'd2 ? 10'd254 : 10'd62)))
				next_state = (mode_r == 1'b1) ? cal_best_result : output_res; // temp sink
			else
				next_state = solve_x;
		end

		output_res: begin
			if (counter_r + 10'b1 == find_count_r[0] || find_count_r[0] == 3'b0)
				next_state = setting;
			else
				next_state = output_res;
		end
		cal_best_result: 
			next_state = store_errors;
		store_errors: 
			next_state = sort_result;
		sort_result:
			next_state = (best_p_r[1] && best_p_r[0]) ? sort_result_2 : output_res_soft;
		sort_result_2: 
		    next_state = output_res_soft;
		output_res_soft: begin
			if(counter_r == err_cnt_r - 1 || find_result_0 || find_result_1 || find_result_2 || (find_result_3 && counter_r == 10'd1))
				next_state = setting;
			else
				next_state = output_res_soft;
		end
	endcase
end


// Counter
always @(*) begin
	counter_w = counter_r;
	if (cur_state == get_input_stage3) begin
		if (counter_r == (code_r == 2'd3 ? 10'd127 : (code_r == 10'd2 ? 10'd31 : 10'd7)))
			counter_w = 10'b0;
		else
			counter_w = counter_r + 10'b1;
	end
	else if (cur_state == solve_x) begin
		if (counter_r == (code_r == 2'd3 ? 10'd1022 : (code_r == 2'd2 ? 10'd254 : 10'd62)))
			counter_w = 10'b0;
		else
			counter_w = counter_r + 10'b1;
	end
	else if(cur_state == cal_param) begin
		if (counter_r == (code_r == 2'd3 ? 10'd52 : 10'd14))
			counter_w = 10'b0;
		else begin
			shift = 10'd1;
			if (code_r == 2'd2) begin
				if (counter_r == 10'd3)
					shift = 10'd3;
				else if (counter_r == 10'd9)
					shift = 10'd2;
			end
			else if (code_r == 2'd1) begin
				if (counter_r == 10'd1)
					shift = 10'd5;
				else if (counter_r == 10'd8)
					shift = 10'd3;
			end
			counter_w = counter_r + shift;
		end
	end

	else if (cur_state == output_res) begin
		if (counter_r + 10'b1 == find_count_r[0] || find_count_r[0] == 3'b0)
			counter_w = 10'b0;
		else
			counter_w = counter_r + 10'b1;
	end
	else if (cur_state == output_res_soft) begin
		if(counter_r == err_cnt_r - 1 || find_result_0 || find_result_1 || find_result_2 || (find_result_3 && counter_r == 10'd1))
			counter_w = 10'b0;
		else 
			counter_w = counter_r + 10'b1;
	end
end

always @(*) begin
	odata_w = odata_r;
	finish_w = 1'b0;
	for(p = 0; p < 4; p++) begin
		s1_w[p] = s1_r[p];
		s3_w[p] = s3_r[p];
		s5_w[p] = s5_r[p];
		s7_w[p] = s7_r[p];
		x_1_w[p] = x_1_r[p];
		x_2_w[p] = x_2_r[p];
		x_3_w[p] = x_3_r[p];
		x_4_w[p] = x_4_r[p];
		find_count_w[p] = find_count_r[p];
		ans_1_w[p] = ans_1_r[p];
		ans_2_w[p] = ans_2_r[p];
		ans_3_w[p] = ans_3_r[p];
		ans_4_w[p] = ans_4_r[p];
		ans_1_2_llr_w[p] = ans_1_2_llr_r[p];
		ans_3_4_llr_w[p] = ans_3_4_llr_r[p];
		R0_w[p] = 10'b0; // R0_r[p];
		R1_w[p] = 10'b0; // R1_r[p];
		R2_w[p] = 10'b0; // R2_r[p];
		R3_w[p] = 10'b0; // R3_r[p];
		R4_w[p] = 10'b0; // R4_r[p];
		R5_w[p] = 10'b0; // R5_r[p];
	end
	global_idx0_llr_w = global_idx0_llr_r;
	global_idx1_llr_w = global_idx1_llr_r;
	local_min0_w = local_min0_r;
	local_min1_w = local_min1_r;
	local_idx0_w = local_idx0_r;
	local_idx1_w = local_idx1_r;
	global_min0_w = global_min0_r;
	global_min1_w = global_min1_r;
	global_idx0_w = global_idx0_r;
	global_idx1_w = global_idx1_r;
	// base_score_w  = base_score_r;
	best_p_w     = best_p_r;
	err_buf_w[0] = err_buf_r[0];
	err_buf_w[1] = err_buf_r[1];
	err_buf_w[2] = err_buf_r[2];
	err_buf_w[3] = err_buf_r[3];
	err_buf_w[4] = err_buf_r[4];
	err_buf_w[5] = err_buf_r[5];
	err_cnt_w = err_cnt_r;
	case(cur_state)
		get_input_stage1: begin
			//==================== Step 1: Find the two local min ==========================
			// local_min0 = 8'hff;
			// local_min1 = 8'hff;
			// local_idx0 = 0;
			// local_idx1 = 0;
			// $display("counter_r = %d", counter_r);
			// $display("idata = %b", idata);

			//==================== Step 2 : trans local index to global index ==========================
			// local_to_global_idx0 = length - 8 * (counter_r + 1) + local_idx0; // change
			// local_to_global_idx1 = length - 8 * (counter_r + 1) + local_idx1;

			//==================== Step 4 : determine whether the new global indexes are in this cycle ================== 
			// bit_in_this_block_0 = (global_idx0_w < length - 8 * counter_r) && (global_idx0_w >= length - 8 * (counter_r + 1));  // change
			// bit_in_this_block_1 = (global_idx1_w < length - 8 * counter_r) && (global_idx1_w >= length - 8 * (counter_r + 1));

		end

		get_input_stage2: begin

			for (i = 0; i < 8; i++)
				if(idata_r[8*i + 7])
					abs_llr[i] = -idata_r[8*i +: 7];
				else
					abs_llr[i] = idata_r[8*i +: 7];

			{local_min0, local_min1, local_idx0, local_idx1} = min_2(
				abs_llr[0], abs_llr[1], abs_llr[2], abs_llr[3], 
				abs_llr[4], abs_llr[5], abs_llr[6], counter_r == 10'b0 ? 7'h7f : abs_llr[7]
			);

			local_min0_w = local_min0;
			local_min1_w = local_min1;
			local_idx0_w = local_idx0;
			local_idx1_w = local_idx1;

			local_to_global_idx0 = length - 8 * (counter_r + 1) + local_idx0;
			local_to_global_idx1 = length - 8 * (counter_r + 1) + local_idx1;
			// local_to_global_idx0 = {length[10:3] - (counter_r + 1), local_idx0};
			// local_to_global_idx1 = {length[10:3] - (counter_r + 1), local_idx1};

			//==================== Step 3 : compare global min and local min ==========================
			if(local_min0 < global_min0_r) begin
				global_min1_w = global_min0_r;
				global_idx1_w = global_idx0_r;
				global_min0_w = local_min0;
				global_idx0_w = local_to_global_idx0;
			end else if(local_min0 < global_min1_r) begin
				global_min1_w = local_min0;
				global_idx1_w = local_to_global_idx0;
			end
			if(local_min1 < global_min1_r) begin
				global_min1_w = local_min1;
				global_idx1_w = local_to_global_idx1;
			end
		end

		get_input_stage3: begin
			//==================== Step 5 : determine the source of Syndrome ============================================
			case({bit_in_this_block_1, bit_in_this_block_0}) 
				2'b00: begin
					syndrome_source[0] = 2'd0; //00
					syndrome_source[1] = 2'd1; //01
					syndrome_source[2] = 2'd2; //10
					syndrome_source[3] = 2'd3; //11
				end
				2'b01: begin
					syndrome_source[0] = 2'd0;
					syndrome_source[1] = 2'd0;
					syndrome_source[2] = 2'd1;
					syndrome_source[3] = 2'd1;					
				end
				2'b10: begin
					syndrome_source[0] = 2'd0;
					syndrome_source[1] = 2'd1;
					syndrome_source[2] = 2'd0;
					syndrome_source[3] = 2'd1;
				end
				2'b11: begin // 代表要從上一輪2bits都沒翻的作為source，這樣才能保證沒有翻4個
					syndrome_source[0] = 2'd0;
					syndrome_source[1] = 2'd0;
					syndrome_source[2] = 2'd0;
					syndrome_source[3] = 2'd0;
				end
				default: begin
					syndrome_source[0] = 2'd0;
					syndrome_source[1] = 2'd0;
					syndrome_source[2] = 2'd0;
					syndrome_source[3] = 2'd0;				
				end
			endcase
			// $display("counter_r= %0d", counter_r);
			// $display("bit_in_this_block_0= %b, bit_in_this_block_1= %b",bit_in_this_block_0, bit_in_this_block_1);
			// $display("local_idx0_r = %d, local_idx1_r = %d", local_idx0_r, local_idx1_r);
		    //================================================================ Step 6 ============================================================================================
		    for(p = 0; p < 4; p++) begin
		    	for(i = 0; i < 8; i++) begin
		    		r_hard[p][i] = idata_r[8*i + 7];
		    		if(p == 1 && bit_in_this_block_0 && i == local_idx0_r) 
		    			r_hard[p][i] = ~r_hard[p][i];
		    		if(p == 2 && bit_in_this_block_0 && bit_in_this_block_1 && i == local_idx1_r)
		    		    r_hard[p][i] = ~r_hard[p][i];
		    		if(p == 2 && !bit_in_this_block_0 && bit_in_this_block_1 && i == local_idx0_r)
		    		    r_hard[p][i] = ~r_hard[p][i];
		    		if(p == 3 && bit_in_this_block_0 && i == local_idx0_r) 
		    			r_hard[p][i] = ~r_hard[p][i];
		    		if(p == 3 && bit_in_this_block_0 && bit_in_this_block_1 && i == local_idx1_r) 
		    			r_hard[p][i] = ~r_hard[p][i];
		    		if(p == 3 && !bit_in_this_block_0 && bit_in_this_block_1 && i == local_idx0_r) 
		    			r_hard[p][i] = ~r_hard[p][i];
		    	end
		    	if (code_r == 2'd1) begin
				    s1_w[p][5] = r_hard[p][5] ^ s1_r[syndrome_source[p]][3] ^ s1_r[syndrome_source[p]][2];
				    s1_w[p][4] = r_hard[p][4] ^ s1_r[syndrome_source[p]][2] ^ s1_r[syndrome_source[p]][1];
				    s1_w[p][3] = r_hard[p][3] ^ s1_r[syndrome_source[p]][1] ^ s1_r[syndrome_source[p]][0] ^ s1_r[syndrome_source[p]][5];
				    s1_w[p][2] = r_hard[p][2] ^ r_hard[p][7] ^ s1_r[syndrome_source[p]][4] ^ s1_r[syndrome_source[p]][0];
				    s1_w[p][1] = r_hard[p][1] ^ r_hard[p][7] ^ s1_r[syndrome_source[p]][5] ^ r_hard[p][6] ^ s1_r[syndrome_source[p]][3];
				    s1_w[p][0] = r_hard[p][0] ^ r_hard[p][6] ^ s1_r[syndrome_source[p]][4] ^ s1_r[syndrome_source[p]][3];

				    s3_w[p][5] = r_hard[p][7] ^ r_hard[p][5] ^ s3_r[syndrome_source[p]][5] ^ s3_r[syndrome_source[p]][2];
				    s3_w[p][4] = r_hard[p][6] ^ r_hard[p][4] ^ s3_r[syndrome_source[p]][5] ^ s3_r[syndrome_source[p]][4] ^ s3_r[syndrome_source[p]][1];
				    s3_w[p][3] = r_hard[p][7] ^ r_hard[p][3] ^ s3_r[syndrome_source[p]][5] ^ s3_r[syndrome_source[p]][4] ^ s3_r[syndrome_source[p]][3] ^ s3_r[syndrome_source[p]][2] ^ s3_r[syndrome_source[p]][0];
				    s3_w[p][2] = r_hard[p][7] ^ r_hard[p][6] ^ r_hard[p][2] ^ s3_r[syndrome_source[p]][5] ^ s3_r[syndrome_source[p]][4] ^ s3_r[syndrome_source[p]][3] ^ s3_r[syndrome_source[p]][2] ^ s3_r[syndrome_source[p]][1];
				    s3_w[p][1] = r_hard[p][7] ^ r_hard[p][6] ^ r_hard[p][1] ^ s3_r[syndrome_source[p]][4] ^ s3_r[syndrome_source[p]][3] ^ s3_r[syndrome_source[p]][1] ^ s3_r[syndrome_source[p]][0];
				    s3_w[p][0] = r_hard[p][6] ^ r_hard[p][0] ^ s3_r[syndrome_source[p]][3] ^ s3_r[syndrome_source[p]][0];
				end
				else if (code_r == 2'd2) begin
					s1_w[p][7] = r_hard[p][7] ^ s1_r[syndrome_source[p]][5] ^ s1_r[syndrome_source[p]][4] ^ s1_r[syndrome_source[p]][3];
					s1_w[p][6] = r_hard[p][6] ^ s1_r[syndrome_source[p]][4] ^ s1_r[syndrome_source[p]][3] ^ s1_r[syndrome_source[p]][2];
					s1_w[p][5] = r_hard[p][5] ^ s1_r[syndrome_source[p]][3] ^ s1_r[syndrome_source[p]][2] ^ s1_r[syndrome_source[p]][1] ^ s1_r[syndrome_source[p]][7];
					s1_w[p][4] = r_hard[p][4] ^ s1_r[syndrome_source[p]][2] ^ s1_r[syndrome_source[p]][1] ^ s1_r[syndrome_source[p]][0] ^ s1_r[syndrome_source[p]][6];
					s1_w[p][3] = r_hard[p][3] ^ s1_r[syndrome_source[p]][1] ^ s1_r[syndrome_source[p]][0] ^ s1_r[syndrome_source[p]][4] ^ s1_r[syndrome_source[p]][3];
					s1_w[p][2] = r_hard[p][2] ^ s1_r[syndrome_source[p]][7] ^ s1_r[syndrome_source[p]][5] ^ s1_r[syndrome_source[p]][4] ^ s1_r[syndrome_source[p]][2] ^ s1_r[syndrome_source[p]][0];
					s1_w[p][1] = r_hard[p][1] ^ s1_r[syndrome_source[p]][7] ^ s1_r[syndrome_source[p]][6] ^ s1_r[syndrome_source[p]][5] ^ s1_r[syndrome_source[p]][1];
					s1_w[p][0] = r_hard[p][0] ^ s1_r[syndrome_source[p]][6] ^ s1_r[syndrome_source[p]][5] ^ s1_r[syndrome_source[p]][4] ^ s1_r[syndrome_source[p]][0];

					s3_w[p][7] = r_hard[p][7] ^ s3_r[syndrome_source[p]][7] ^ s3_r[syndrome_source[p]][5] ^ s3_r[syndrome_source[p]][2] ^ s3_r[syndrome_source[p]][1];
					s3_w[p][6] = r_hard[p][6] ^ s3_r[syndrome_source[p]][7] ^ s3_r[syndrome_source[p]][6] ^ s3_r[syndrome_source[p]][4] ^ s3_r[syndrome_source[p]][1] ^ s3_r[syndrome_source[p]][0];
					s3_w[p][5] = r_hard[p][5] ^ s3_r[syndrome_source[p]][7] ^ s3_r[syndrome_source[p]][6] ^ s3_r[syndrome_source[p]][3] ^ s3_r[syndrome_source[p]][2] ^ s3_r[syndrome_source[p]][1] ^ s3_r[syndrome_source[p]][0];
					s3_w[p][4] = r_hard[p][4] ^ s3_r[syndrome_source[p]][7] ^ s3_r[syndrome_source[p]][6] ^ s3_r[syndrome_source[p]][0];
					s3_w[p][3] = r_hard[p][3] ^ s3_r[syndrome_source[p]][7] ^ s3_r[syndrome_source[p]][6] ^ s3_r[syndrome_source[p]][2] ^ s3_r[syndrome_source[p]][1];
					s3_w[p][2] = r_hard[p][2] ^ s3_r[syndrome_source[p]][7] ^ s3_r[syndrome_source[p]][6] ^ s3_r[syndrome_source[p]][5] ^ s3_r[syndrome_source[p]][1] ^ s3_r[syndrome_source[p]][0];
					s3_w[p][1] = r_hard[p][1] ^ s3_r[syndrome_source[p]][7] ^ s3_r[syndrome_source[p]][6] ^ s3_r[syndrome_source[p]][4] ^ s3_r[syndrome_source[p]][2] ^ s3_r[syndrome_source[p]][1] ^ s3_r[syndrome_source[p]][0];
					s3_w[p][0] = r_hard[p][0] ^ s3_r[syndrome_source[p]][6] ^ s3_r[syndrome_source[p]][3] ^ s3_r[syndrome_source[p]][2] ^ s3_r[syndrome_source[p]][0];
				end
				else begin
					s1_w[p][9] = s1_r[syndrome_source[p]][1]   ^ s1_r[syndrome_source[p]][8];
					s1_w[p][8] = s1_r[syndrome_source[p]][0]   ^ s1_r[syndrome_source[p]][7];
					s1_w[p][7] = r_hard[p][7] ^ s1_r[syndrome_source[p]][9] ^ s1_r[syndrome_source[p]][6];
					s1_w[p][6] = r_hard[p][6] ^ s1_r[syndrome_source[p]][8] ^ s1_r[syndrome_source[p]][5];
					s1_w[p][5] = r_hard[p][5] ^ s1_r[syndrome_source[p]][7] ^ s1_r[syndrome_source[p]][4];
					s1_w[p][4] = r_hard[p][4] ^ s1_r[syndrome_source[p]][6] ^ s1_r[syndrome_source[p]][3];
					s1_w[p][3] = r_hard[p][3] ^ s1_r[syndrome_source[p]][5] ^ s1_r[syndrome_source[p]][2] ^ s1_r[syndrome_source[p]][9];
					s1_w[p][2] = r_hard[p][2] ^ s1_r[syndrome_source[p]][4];
					s1_w[p][1] = r_hard[p][1] ^ s1_r[syndrome_source[p]][3];
					s1_w[p][0] = r_hard[p][0] ^ s1_r[syndrome_source[p]][2] ^ s1_r[syndrome_source[p]][9];

					s3_w[p][9] = s3_r[syndrome_source[p]][1]   ^ s3_r[syndrome_source[p]][9] ^ s3_r[syndrome_source[p]][8];
					s3_w[p][8] = s3_r[syndrome_source[p]][0]   ^ s3_r[syndrome_source[p]][9] ^ s3_r[syndrome_source[p]][8] ^ s3_r[syndrome_source[p]][7];
					s3_w[p][7] = r_hard[p][7] ^ s3_r[syndrome_source[p]][9] ^ s3_r[syndrome_source[p]][8] ^ s3_r[syndrome_source[p]][7] ^ s3_r[syndrome_source[p]][6];
					s3_w[p][6] = r_hard[p][6] ^ s3_r[syndrome_source[p]][8] ^ s3_r[syndrome_source[p]][7] ^ s3_r[syndrome_source[p]][6] ^ s3_r[syndrome_source[p]][5];
					s3_w[p][5] = r_hard[p][5] ^ s3_r[syndrome_source[p]][7] ^ s3_r[syndrome_source[p]][6] ^ s3_r[syndrome_source[p]][5] ^ s3_r[syndrome_source[p]][4];
					s3_w[p][4] = r_hard[p][4] ^ s3_r[syndrome_source[p]][6] ^ s3_r[syndrome_source[p]][5] ^ s3_r[syndrome_source[p]][4] ^ s3_r[syndrome_source[p]][3];
					s3_w[p][3] = r_hard[p][3] ^ s3_r[syndrome_source[p]][5] ^ s3_r[syndrome_source[p]][4] ^ s3_r[syndrome_source[p]][3] ^ s3_r[syndrome_source[p]][2] ^ s3_r[syndrome_source[p]][9];
					s3_w[p][2] = r_hard[p][2] ^ s3_r[syndrome_source[p]][4] ^ s3_r[syndrome_source[p]][3] ^ s3_r[syndrome_source[p]][2] ^ s3_r[syndrome_source[p]][9];
					s3_w[p][1] = r_hard[p][1] ^ s3_r[syndrome_source[p]][3] ^ s3_r[syndrome_source[p]][2] ^ s3_r[syndrome_source[p]][9];
					s3_w[p][0] = r_hard[p][0] ^ s3_r[syndrome_source[p]][2] ^ s3_r[syndrome_source[p]][9];

					s5_w[p][9] = s5_r[syndrome_source[p]][1]   ^ s5_r[syndrome_source[p]][3] ^ s5_r[syndrome_source[p]][5] ^ s5_r[syndrome_source[p]][7] ^ s5_r[syndrome_source[p]][8];
					s5_w[p][8] = s5_r[syndrome_source[p]][0]   ^ s5_r[syndrome_source[p]][2] ^ s5_r[syndrome_source[p]][4] ^ s5_r[syndrome_source[p]][6] ^ s5_r[syndrome_source[p]][7];
					s5_w[p][7] = r_hard[p][7] ^ s5_r[syndrome_source[p]][6] ^ s5_r[syndrome_source[p]][7] ^ s5_r[syndrome_source[p]][8];
					s5_w[p][6] = r_hard[p][6] ^ s5_r[syndrome_source[p]][5] ^ s5_r[syndrome_source[p]][6] ^ s5_r[syndrome_source[p]][7] ^ s5_r[syndrome_source[p]][9];
					s5_w[p][5] = r_hard[p][5] ^ s5_r[syndrome_source[p]][4] ^ s5_r[syndrome_source[p]][5] ^ s5_r[syndrome_source[p]][6] ^ s5_r[syndrome_source[p]][8];
					s5_w[p][4] = r_hard[p][4] ^ s5_r[syndrome_source[p]][3] ^ s5_r[syndrome_source[p]][4] ^ s5_r[syndrome_source[p]][5] ^ s5_r[syndrome_source[p]][7] ^ s5_r[syndrome_source[p]][9];
					s5_w[p][3] = r_hard[p][3] ^ s5_r[syndrome_source[p]][2] ^ s5_r[syndrome_source[p]][3] ^ s5_r[syndrome_source[p]][4] ^ s5_r[syndrome_source[p]][6] ^ s5_r[syndrome_source[p]][8] ^ s5_r[syndrome_source[p]][9];
					s5_w[p][2] = r_hard[p][2] ^ s5_r[syndrome_source[p]][2] ^ s5_r[syndrome_source[p]][9];
					s5_w[p][1] = r_hard[p][1] ^ s5_r[syndrome_source[p]][3] ^ s5_r[syndrome_source[p]][5] ^ s5_r[syndrome_source[p]][7] ^ s5_r[syndrome_source[p]][9];
					s5_w[p][0] = r_hard[p][0] ^ s5_r[syndrome_source[p]][2] ^ s5_r[syndrome_source[p]][4] ^ s5_r[syndrome_source[p]][6] ^ s5_r[syndrome_source[p]][8] ^ s5_r[syndrome_source[p]][9];

					s7_w[p][9] = s7_r[syndrome_source[p]][1]   ^ s7_r[syndrome_source[p]][2] ^ s7_r[syndrome_source[p]][9];
					s7_w[p][8] = s7_r[syndrome_source[p]][0]   ^ s7_r[syndrome_source[p]][2] ^ s7_r[syndrome_source[p]][8];
					s7_w[p][7] = r_hard[p][7] ^ s7_r[syndrome_source[p]][2] ^ s7_r[syndrome_source[p]][7] ^ s7_r[syndrome_source[p]][9];
					s7_w[p][6] = r_hard[p][6] ^ s7_r[syndrome_source[p]][2] ^ s7_r[syndrome_source[p]][6] ^ s7_r[syndrome_source[p]][8] ^ s7_r[syndrome_source[p]][9];
					s7_w[p][5] = r_hard[p][5] ^ s7_r[syndrome_source[p]][2] ^ s7_r[syndrome_source[p]][5] ^ s7_r[syndrome_source[p]][7] ^ s7_r[syndrome_source[p]][8];
					s7_w[p][4] = r_hard[p][4] ^ s7_r[syndrome_source[p]][2] ^ s7_r[syndrome_source[p]][4] ^ s7_r[syndrome_source[p]][6] ^ s7_r[syndrome_source[p]][7];
					s7_w[p][3] = r_hard[p][3] ^ s7_r[syndrome_source[p]][2] ^ s7_r[syndrome_source[p]][3] ^ s7_r[syndrome_source[p]][5] ^ s7_r[syndrome_source[p]][6];
					s7_w[p][2] = r_hard[p][2] ^ s7_r[syndrome_source[p]][4] ^ s7_r[syndrome_source[p]][5];
					s7_w[p][1] = r_hard[p][1] ^ s7_r[syndrome_source[p]][3] ^ s7_r[syndrome_source[p]][4];
					s7_w[p][0] = r_hard[p][0] ^ s7_r[syndrome_source[p]][2] ^ s7_r[syndrome_source[p]][3];
				end
		    end
		end
		cal_param: begin
			for(p = 0; p < 4; p++) begin
				// for the weird synthesis problem
				find_count_w[p] = 3'b0;
				R0_w[p] = R0_r[p];
				R1_w[p] = R1_r[p];
				R2_w[p] = R2_r[p];
				R3_w[p] = R3_r[p];
				R4_w[p] = R4_r[p];
				R5_w[p] = R5_r[p];

				case(counter_r[5:0])
					6'd0:  R0_w[p] = mul_out[p];
					6'd1:  R0_w[p] = mul_out[p];
					6'd2:  begin R2_w[p] = mul_out[p]; R3_w[p] = R0_r[p] ^ s3[p]; end
					6'd3:  R0_w[p] = mul_out[p];
					6'd4:  R1_w[p] = mul_out[p];
					6'd5:  R0_w[p] = mul_out[p];
					6'd6:  begin R1_w[p] = mul_out[p]; if (code_r == 2'd1) R3_w[p] = R0_r[p] ^ s3[p]; end
					6'd7:  R0_w[p] = mul_out[p];
					6'd8:  R0_w[p] = mul_out[p];
					6'd9:  R0_w[p] = mul_out[p];
					6'd10: R0_w[p] = mul_out[p];
					6'd11: R0_w[p] = mul_out[p];
					6'd12: R0_w[p] = mul_out[p];
					6'd13: R0_w[p] = mul_out[p];
					6'd14: begin R5_w[p] = mul_out[p]; if (code_r != 2'd3) x_2_w[p] = mul_out[p]; end
					6'd15: R1_w[p] = mul_out[p];
					6'd16: R2_w[p] = mul_out[p];
					6'd17: begin R0_w[p] = mul_out[p]; R1_w[p] = R1_r[p] ^ R2_r[p]; end
					6'd18: begin R0_w[p] = mul_out[p]; R4_w[p] = R1_r[p] ^ s5[p]; end
					6'd19: R1_w[p] = mul_out[p];
					6'd20: R0_w[p] = mul_out[p];
					6'd21: R1_w[p] = mul_out[p];
					6'd22: R0_w[p] = mul_out[p];
					6'd23: R1_w[p] = mul_out[p];
					6'd24: R0_w[p] = mul_out[p];
					6'd25: R0_w[p] = mul_out[p];
					6'd26: R0_w[p] = mul_out[p];
					6'd27: R0_w[p] = mul_out[p];
					6'd28: R0_w[p] = mul_out[p];
					6'd29: R0_w[p] = mul_out[p];
					6'd30: R0_w[p] = mul_out[p];
					6'd31: R3_w[p] = mul_out[p];
					6'd32: R0_w[p] = mul_out[p];
					6'd33: R0_w[p] = mul_out[p];
					6'd34: begin R1_w[p] = mul_out[p]; s3_w[p] = R3_w[p] ^ R5_r[p]; end
					6'd35: begin R1_w[p] = mul_out[p]; R0_w[p] = R0_r[p] ^ R1_r[p]; end
					6'd36: begin R0_w[p] = mul_out[p]; R1_w[p] = R0_r[p] ^ R1_r[p]; end
					6'd37: begin R0_w[p] = mul_out[p]; R2_w[p] = s7[p]   ^ R1_r[p]; end
					6'd38: R1_w[p] = mul_out[p];
					6'd39: R0_w[p] = mul_out[p];
					6'd40: R1_w[p] = mul_out[p];
					6'd41: R0_w[p] = mul_out[p];
					6'd42: R1_w[p] = mul_out[p];
					6'd43: R0_w[p] = mul_out[p];
					6'd44: R0_w[p] = mul_out[p];
				    6'd45: R0_w[p] = mul_out[p];
					6'd46: R0_w[p] = mul_out[p];
					6'd47: R0_w[p] = mul_out[p];
					6'd48: R0_w[p] = mul_out[p];
					6'd49: R0_w[p] = mul_out[p];
					6'd50: R0_w[p]= mul_out[p];
					6'd51: begin R2_w[p] = mul_out[p]; R1_w[p] = R0_r[p] ^ R3_r[p]; end
					6'd52: begin x_3_w[p] = mul_out[p]; x_2_w[p] = s3_r[p] ^ R0_r[p]; end
					default: ;
				endcase
				// else if (code_r == 2'd2)
				// else
				x_1_w[p] = s1[p];
				if (counter_r == 10'd52) begin
					// x_squ_param;
					// x_cube_param;
					x_4_w[p] = R2_r[p]; // x_quad_param;
				end
			end
		end
		solve_x: begin
			a_n1 = code_r == 2'd3 ? 10'b1000000100 : (code_r == 2'd2 ? 10'b10001110 : 10'b100001); // a^-1 
			a_n2 = code_r == 2'd3 ? 10'b0100000010 : (code_r == 2'd2 ? 10'b01000111 : 10'b110001); // a^-2
			a_n3 = 10'b0010000001; // a^-3
			a_n4 = 10'b1001000100; // a^-4
			mask = {10{code_r == 2'd3}};
			for(p = 0; p < 4; p++) begin
				x_1_w[p] = mul(x_1_r[p], a_n1, code_r);
				x_2_w[p] = mul(x_2_r[p], a_n2, code_r);
				x_3_w[p] = mul(x_3_r[p], a_n3, code_r);
				x_4_w[p] = mul(x_4_r[p], a_n4, code_r);
				poly_sum[p] = x_1_r[p] ^ x_2_r[p] ^ (mask & x_3_r[p]) ^ (mask & x_4_r[p]);
				if (poly_sum[p][5:0] == 6'b000001 && (code_r == 2'd1 || poly_sum[p][7:6] == 2'b00) && (code_r != 2'd3 || poly_sum[p][9:8] == 2'b00)) begin
					find_count_w[p] = find_count_r[p] + 3'd1;
					case(find_count_r[p])
						3'd0: begin
							ans_1_w[p] = counter_r;
							ans_1_2_llr_w[p] = ans_1_2_llr_r[p] + llr_buf[0];
						end
						3'd1: begin
							ans_2_w[p] = counter_r;
							ans_1_2_llr_w[p] = ans_1_2_llr_r[p] + llr_buf[0];
						end
						3'd2: begin
							ans_3_w[p] = counter_r;
							ans_3_4_llr_w[p] = ans_3_4_llr_r[p] + llr_buf[0];
						end
						3'd3: begin
							ans_4_w[p] = counter_r;
							ans_3_4_llr_w[p] = ans_3_4_llr_r[p] + llr_buf[0];
						end
					endcase
				end
				if (counter_r == global_idx0_r)
					global_idx0_llr_w = llr_buf[0];
				if (counter_r == global_idx1_r)
					global_idx1_llr_w = llr_buf[0];
			end
		end
		// For hard decision output
		output_res: begin
			// reset
			s1_w[0]   = 8'b0;
			s3_w[0]   = 8'b0;
			s5_w[0]   = 8'b0;
			s7_w[0]   = 8'b0;
			// output
			finish_w = 1'b1;
			if (find_count_r[0] == 3'd0)
				odata_w = 10'd1023;
			else if (counter_r == 10'd0)
				odata_w = ans_1_r[0];
			else if (counter_r == 10'd1)
				odata_w = ans_2_r[0];
			else if (counter_r == 10'd2)
				odata_w = ans_3_r[0];
			else if (counter_r == 10'd3)
				odata_w = ans_4_r[0];
			if (counter_r + 10'b1 == find_count_r[0] || find_count_r[0] == 3'b0)
				find_count_w[0] = 3'd0;
		end
		cal_best_result: begin
			best_score = 10'd1023;
			best_p_w = best_p_r;
			// $display("p = %d, s1[p] = %d, s3[p] = %d, s5[p] = %d, s7[p] = %d",p , s1[p], s3[p], s5[p], s7[p]);
			//Find the best p
			for(p = 0; p < 4; p++) begin
				score[p] = 10'd1023;
				
				if(code_r == 2'd3) begin
					// if((ans_1_r[p] != 0 && ans_2_r[p] != 0 && ans_3_r[p] != 0 && ans_4_r[p] != 0) || (find_count_r[p] == 3'd4 && (ans_1_r[p] == 0 || ans_2_r[p] == 0 || ans_3_r[p] == 0 || ans_4_r[p] == 0)))begin // 這裡要改
					if(!decode_failed[p]) begin
						// ans_1t4_llr[p] = ans_1_2_llr_r[p] + ans_3_4_llr_r[p];
						case(p)
							0: score[p] = ans_1_2_llr_r[p] + ans_3_4_llr_r[p];
							1: score[p] = ans_1_2_llr_r[p] + ans_3_4_llr_r[p] + global_idx0_llr_r;
							2: score[p] = ans_1_2_llr_r[p] + ans_3_4_llr_r[p] + global_idx1_llr_r;
							3: score[p] = ans_1_2_llr_r[p] + ans_3_4_llr_r[p] + (global_idx0_llr_r + global_idx1_llr_r);
						endcase
					end
				end
				else begin
					// $display("p = %d, s1[p] = %d, s3[p] = %d",p , s1[p], s3[p]);
					// if((ans_1_r[p] != 0 && ans_2_r[p] != 0) || (find_count_r[p] == 3'd2 && (ans_1_r[p] == 0 || ans_2_r[p] == 0))) begin // 這裡要改
					if(!decode_failed[p]) begin
						case(p)
							0: score[p] = ans_1_2_llr_r[p];
							1: score[p] = ans_1_2_llr_r[p] + global_idx0_llr_r;
							2: score[p] = ans_1_2_llr_r[p] + global_idx1_llr_r;
							3: score[p] = ans_1_2_llr_r[p] + global_idx0_llr_r + global_idx1_llr_r;
						endcase
					end
				end

				if(score[p] < best_score) begin
					best_score = score[p];
					best_p_w = p;
				end
			end

		end
		store_errors: begin 
			//store the error number 
			case(best_p_r)
				2'b00: begin
					err_buf_w[0] = ans_1_r[0];
					err_buf_w[1] = ans_2_r[0];
					err_buf_w[2] = code_r == 2'd3 ? ans_3_r[0]: 10'd1023;
					err_buf_w[3] = code_r == 2'd3 ? ans_4_r[0]: 10'd1023;
					// err_buf_w[4] = 10'd1023;
					// err_buf_w[5] = 10'd1023;
					err_cnt_w = code_r == 2'd3 ? 3'd4 : 2'd2;
				end
				2'b01: begin
					err_buf_w[0] = ans_1_r[1];
					err_buf_w[1] = ans_2_r[1];
					err_buf_w[2] = code_r == 2'd3 ? ans_3_r[1]: 10'd1023;
					err_buf_w[3] = code_r == 2'd3 ? ans_4_r[1]: 10'd1023;
					err_buf_w[4] = global_idx0_r;
					// err_buf_w[5] = 10'd1023;
					err_cnt_w = code_r == 2'd3 ? 3'd5 : 2'd3;
				end
				2'b10: begin
					err_buf_w[0] = ans_1_r[2];
					err_buf_w[1] = ans_2_r[2];
					err_buf_w[2] = code_r == 2'd3 ? ans_3_r[2]: 10'd1023;
					err_buf_w[3] = code_r == 2'd3 ? ans_4_r[2]: 10'd1023;
					err_buf_w[4] = global_idx1_r;
					// err_buf_w[5] = 10'd1023;
					err_cnt_w = code_r == 2'd3 ? 3'd5 : 2'd3;
				end
				2'b11: begin
					err_buf_w[0] = ans_1_r[3];
					err_buf_w[1] = ans_2_r[3];
					err_buf_w[2] = code_r == 2'd3 ? ans_3_r[3]: 10'd1023;
					err_buf_w[3] = code_r == 2'd3 ? ans_4_r[3]: 10'd1023;
					err_buf_w[4] = global_idx0_r;
					err_buf_w[5] = global_idx1_r;
					err_cnt_w = code_r == 2'd3 ? 3'd6 : 3'd4;
				end
			endcase
			
			// // sort the error number
			// for(i = 0; i < 6; i++) begin 
			// 	for(j = 0; j < 5 - i; j++) begin
			// 		if (err_buf_w[j] > err_buf_w[j+1]) begin
			// 			tmp            = err_buf_w[j];
			// 			err_buf_w[j]   = err_buf_w[j+1];
			// 			err_buf_w[j+1] = tmp;
			// 		end
			// 	end
			// end

		end
		sort_result: begin
			err_cnt_w = err_cnt_r;
			// for(i = 0; i < 5; i++) begin 
			// 	for(j = 0; j < 5 - i; j++) begin
			// 		if (err_buf_w[j] > err_buf_w[j+1]) begin
			// 			tmp            = err_buf_w[j];
			// 			err_buf_w[j]   = err_buf_w[j+1];
			// 			err_buf_w[j+1] = tmp;
			// 		end
			// 	end
			// end
			if(code_r == 2'd3) begin
				if (best_p_r[0]) begin
				    for (j = 4; j > 0 && err_buf_r[j-1] > global_idx0_r; j = j - 1) begin
				        err_buf_w[j] = err_buf_r[j-1];
				    end
				    err_buf_w[j] = global_idx0_r;
				end
				if (best_p_r[1] && !best_p_r[0]) begin
				    for (j = 4; j > 0 && err_buf_r[j-1] > global_idx1_r; j = j - 1) begin
				        err_buf_w[j] = err_buf_r[j-1];
				    end
				    err_buf_w[j] = global_idx1_r;
				end
			end
			else begin
				if (best_p_r[0]) begin
				    for (j = 2; j > 0 && err_buf_r[j-1] > global_idx0_r; j = j - 1) begin
				        err_buf_w[j] = err_buf_r[j-1];
				    end
				    err_buf_w[j] = global_idx0_r;
				end
				if (best_p_r[1] && !best_p_r[0]) begin
				    for (j = 2; j > 0 && err_buf_r[j-1] > global_idx1_r; j = j - 1) begin
				        err_buf_w[j] = err_buf_r[j-1];
				    end
				    err_buf_w[j] = global_idx1_r;
				end
			end
		end
		sort_result_2: begin
			if(code_r == 2'd3) begin
				for (j = 5; j > 0 && err_buf_r[j-1] > global_idx1_r; j = j - 1) begin
					err_buf_w[j] = err_buf_r[j-1];
				end
				err_buf_w[j] = global_idx1_r;
			end
			else begin
				for (j = 3; j > 0 && err_buf_r[j-1] > global_idx1_r; j = j - 1) begin
					err_buf_w[j] = err_buf_r[j-1];
				end
				err_buf_w[j] = global_idx1_r;
			end
		end
		output_res_soft: begin
			finish_w = 1'b1;
			//reset
			// global_min0_w = 8'hff;
			// global_min1_w = 8'hff;
			// base_score_w  = 0;
			// for(p = 0; p < 4; p++) begin
			// 	// find_count_w[p] <= 0;
			// 	s1_w[p]      = 6'b0;
			// 	s3_w[p]      = 6'b0;
			// 	s5_w[p]      = 6'b0;
			// 	s7_w[p]      = 6'b0;
			// 	ans_1_w[p]   = 8'b0;
			// 	ans_2_w[p]   = 8'b0;
			// 	ans_3_w[p]   = 8'b0;
			// 	ans_4_w[p]   = 8'b0;
			// end
			// $display("counter_r = %d, err_cnt_r = %d",counter_r,err_cnt_r);
			// if(decode_failed[0] && decode_failed[1] && decode_failed[2] && decode_failed[3]) begin
			// 	odata_w = 10'd1023;
			// end
			// else begin
			if(find_result_0)
				odata_w = 10'd1023;
			else if(find_result_1)
				odata_w = global_idx0_r;
			else if(find_result_2)
				odata_w = global_idx1_r;
			else if(find_result_3) begin
				if(counter_r == 10'd0) begin
					odata_w = (global_idx0_r < global_idx1_r) ? global_idx0_r: global_idx1_r;
				end
				else begin
					odata_w = (global_idx0_r < global_idx1_r) ? global_idx1_r: global_idx0_r;
				end
			end
			else begin
				if(counter_r[2:0] < err_cnt_r) begin
					odata_w = err_buf_r[counter_r[2:0]];
					// if (counter_r == err_cnt_r -1) begin
					// 	find_count_w[0] = 0;
					// 	find_count_w[1] = 0;
					// 	find_count_w[2] = 0;
					// 	find_count_w[3] = 0;
					// end 
				end
			end
					// odata_w = counter_r == 10'd0 ? 
				// if(counter_r< err_cnt_r) begin
				// 	odata_w = err_buf_r[counter_r];
				// 	if (counter_r == err_cnt_r -1) begin
				// 		find_count_w[0] = 0;
				// 		find_count_w[1] = 0;
				// 		find_count_w[2] = 0;
				// 		find_count_w[3] = 0;
				// 	end 
				// end

				// else begin 
				// 	odata_w = 10'b0;
				// 	find_count_w[0] = 0;
				// 	find_count_w[1] = 0;
				// 	find_count_w[2] = 0;
				// 	find_count_w[3] = 0;
				// end
			// end

			// $display("counter_r= %d, err_buf_r[counter_r] = %d",counter_r, err_buf_r[counter_r]);
		end
		default:;
	endcase
end

// Sequential

always @ (posedge clk) begin
	if (!rstn) begin
		idata_r[63:0] <= 64'b0;
	end
	else if(cur_state == setting) begin
		idata_r[63:0] <= 64'b0;
	end
	else begin
		idata_r[63:0] <= idata;
	end
end

always @ (posedge clk) begin
	if (!rstn) begin
 		for(i = 0; i < 1024; i++) begin
 			llr_buf[i] <= 7'b0;
 		end
	end
	else begin
		if(cur_state == get_input_stage2) begin
			for (i = 0; i < 8; i++) begin
				// llr_buf[length - 8*(counter_r + 1) + i] <= (idata_r[8*i + 7] == 1'b1) ? -idata_r[8*i +: 7]: idata_r[8*i +: 7];
				// llr_buf[{length[10:3] - (counter_r + 1), i[2:0]}] <= (idata_r[8*i + 7] == 1'b1) ? -idata_r[8*i +: 7]: idata_r[8*i +: 7];
				llr_buf[i] <= (idata_r[8*i + 7] == 1'b1) ? -idata_r[8*i +: 7]: idata_r[8*i +: 7];
			end
			for (i = 8; i < 1023; i++) begin
				llr_buf[i] <= llr_buf[i-8];
			end
	 	end
		else if (cur_state == solve_x) begin
			for (i = 0; i < 62; i++)
				llr_buf[i] <= llr_buf[i+1];
			if (code_r == 2'd1)
				llr_buf[62] <= llr_buf[0];
			else
				llr_buf[62] <= llr_buf[63];
			for (i = 63; i < 254; i++)
				llr_buf[i] <= llr_buf[i+1];
			if (code_r == 2'd2)
				llr_buf[254] <= llr_buf[0];
			else
				llr_buf[254] <= llr_buf[255];
			for (i = 255; i < 1022; i++)
				llr_buf[i] <= llr_buf[i+1];
			llr_buf[1022] <= llr_buf[0];
		end
	end
end

always @ (posedge clk) begin
	if (!rstn) begin
		err_cnt_r     <= 0;
		err_buf_r[0]  <= 10'd1023;
		err_buf_r[1]  <= 10'd1023;
		err_buf_r[2]  <= 10'd1023;
		err_buf_r[3]  <= 10'd1023;
		err_buf_r[4]  <= 10'd1023;
		err_buf_r[5]  <= 10'd1023;
		// base_score_r  <= 0;
		best_p_r      <= 0;
		local_min0_r  <= 0;
		local_min1_r  <= 0;
		local_idx0_r  <= 0;
		local_idx1_r  <= 0;
		global_min0_r <= 7'h7f;
		global_min1_r <= 7'h7f;
		global_idx0_r <= 0;
		global_idx1_r <= 0; 
	end
	else begin
		err_cnt_r     <= err_cnt_w;
		err_buf_r[0]  <= err_buf_w[0];
		err_buf_r[1]  <= err_buf_w[1];
		err_buf_r[2]  <= err_buf_w[2];
		err_buf_r[3]  <= err_buf_w[3];
		err_buf_r[4]  <= err_buf_w[4];
		err_buf_r[5]  <= err_buf_w[5];
		// base_score_r  <= base_score_w;
		best_p_r      <= best_p_w;
		local_min0_r  <= local_min0_w;
		local_min1_r  <= local_min1_w;
		local_idx0_r  <= local_idx0_w;
		local_idx1_r  <= local_idx1_w;
		global_min0_r <= global_min0_w;
		global_min1_r <= global_min1_w;
		global_idx0_r <= global_idx0_w;
		global_idx1_r <= global_idx1_w;
	end
end

always @ (posedge clk) begin
	if (!rstn) begin
		odata_r           <= 10'b0;
		finish_r          <= 1'b0;
		mode_r            <= 1'b0;
		code_r            <= 2'b0;
		cur_state         <= setting;
		counter_r         <= 10'b0;
		global_idx0_llr_r <= 7'b0;
		global_idx1_llr_r <= 7'b0;
		for(p = 0; p < 4; p++) begin
			s1_r[p]         <= 8'b0;
			s3_r[p]         <= 8'b0;
			s5_r[p]         <= 8'b0;
			s7_r[p]         <= 8'b0;
			x_1_r[p]	    <= 8'b0;
			x_2_r[p]	    <= 8'b0;
			x_3_r[p]	    <= 8'b0;
			x_4_r[p]	    <= 8'b0;
			find_count_r[p] <= 3'b0;
			ans_1_r[p]      <= 10'b0;
			ans_2_r[p]      <= 10'b0;
			ans_3_r[p]      <= 10'b0;
			ans_4_r[p]      <= 10'b0;
			ans_1_2_llr_r[p]  <= 8'b0;
			ans_3_4_llr_r[p]  <= 8'b0;
			R0_r[p]         <= 10'b0;
			R1_r[p]         <= 10'b0;
			R2_r[p]         <= 10'b0;
			R3_r[p]         <= 10'b0;
			R4_r[p]         <= 10'b0;
			R5_r[p]         <= 10'b0;
		end
	end
	else begin
		odata_r           <= odata_w;
		finish_r          <= finish_w;
		mode_r            <= mode_w;
		code_r            <= code_w;
		cur_state         <= next_state;
		counter_r         <= counter_w;
		global_idx0_llr_r <= global_idx0_llr_w;
		global_idx1_llr_r <= global_idx1_llr_w;
		for(p = 0; p < 4; p++) begin
			s1_r[p]         <= s1_w[p];
			s3_r[p]         <= s3_w[p];
			s5_r[p]         <= s5_w[p];
			s7_r[p]         <= s7_w[p];
			x_1_r[p]	    <= x_1_w[p];
			x_2_r[p]	    <= x_2_w[p];
			x_3_r[p]	    <= x_3_w[p];
			x_4_r[p]	    <= x_4_w[p];
			find_count_r[p] <= find_count_w[p];
			ans_1_r[p]      <= ans_1_w[p];
			ans_2_r[p]      <= ans_2_w[p];
			ans_3_r[p]      <= ans_3_w[p];
			ans_4_r[p]      <= ans_4_w[p];
			ans_1_2_llr_r[p]  <= ans_1_2_llr_w[p];
			ans_3_4_llr_r[p]  <= ans_3_4_llr_w[p];
			R0_r[p]         <= R0_w[p];
			R1_r[p]         <= R1_w[p];
			R2_r[p]         <= R2_w[p];
			R3_r[p]         <= R3_w[p];
			R4_r[p]         <= R4_w[p];
			R5_r[p]         <= R5_w[p];
		end
	end
end

endmodule

