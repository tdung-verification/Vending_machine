module counter (
  //input
  input logic i_clk, i_rst_n,
  input logic i_inc,
  //output
  output logic [3:0] o_counter
);
  always_ff @(posedge i_clk) begin: proc_counter
    if (!i_rst_n)
	   o_counter <= '0;
	 else begin
	   if((o_counter < 4'h9) && i_inc)
		  o_counter <= o_counter + 4'h1;
	 end
  end
endmodule