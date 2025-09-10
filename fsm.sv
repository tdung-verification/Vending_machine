module fsm(
  input  logic i_clk,
  input  logic i_nickel, i_dime, i_quarter,
  output logic o_soda,
  output logic [2:0] o_change
);

  typedef enum logic [3:0] { S0, S1, S2, S3, S4, S5, S6, S7, S8 } state_e;
  
  state_e state_d, state_q;

  assign o_state_d = state_d;
  assign o_state_q = state_q;
  // Next state logic
  always_comb begin
    state_d = state_q; // Giữ trạng thái mặc định
    case (state_q)
      S0: begin
        if (i_nickel) state_d = S1;
        else if (i_dime) state_d = S2;
        else if (i_quarter) state_d = S5; // Nhận quarter cấp soda ngay lập tức
        else state_d = S0;
		end
      S1: begin
        if (i_nickel) state_d = S2;
        else if (i_dime) state_d = S3;
        else if (i_quarter) state_d = S6;
		  else state_d = S1;
      end
      S2: begin
        if (i_nickel) state_d = S3;
        else if (i_dime) state_d = S4;
        else if (i_quarter) state_d = S7;
        else state_d = S2;
      end
      S3: begin
        if (i_nickel) state_d = S4;
        else if (i_dime) state_d = S5;
        else if (i_quarter) state_d = S8; 
        else state_d = S3;
      end
      S4,S5,S6,S7,S8: begin
        if (i_nickel) state_d = S1;
        else if (i_dime) state_d = S2;
        else if (i_quarter) state_d = S5; 
        else state_d = S0;
      end
		default: state_d = S0;
    endcase
  end

  // Flip-flop cập nhật trạng thái
  always_ff @(posedge i_clk) begin
    state_q <= state_d;
  end

  // Output logic
      assign o_soda = ((state_q == S4) || (state_q == S5) || (state_q == S6) || (state_q == S7) || (state_q == S8)) ? 1'b1 : 1'b0;
  always_comb begin
    // Giá trị mặc định
    o_change = 3'b000;
    case (state_q)
      S5: o_change = 3'b001; 
      S6: o_change = 3'b010; 
      S7: o_change = 3'b011;
      S8: o_change = 3'b100;
		default: o_change = 3'b000;
    endcase
  end

endmodule
