`timescale 1ns / 1ps

module fsm_tb;

  // Inputs
  reg i_clk;
  reg i_nickel;
  reg i_dime;
  reg i_quarter;

  // Outputs
  wire o_soda;
  wire [2:0] o_change;

  // Instantiate the FSM module
  fsm uut (
    .i_clk(i_clk),
    .i_nickel(i_nickel),
    .i_dime(i_dime),
    .i_quarter(i_quarter),
    .o_soda(o_soda),
    .o_change(o_change)
  );

  // Clock generation
  initial begin
    i_clk = 0;
    forever #5 i_clk = ~i_clk; // 10ns clock period
  end

  // Test sequence
  initial begin
    // Initialize inputs
    i_nickel = 0;
    i_dime = 0;
    i_quarter = 0;

    // Display header for simulation output
    $display("Time\tState\tSoda\tChange");

    // Wait for reset
    #10;

    // Test Case 1: Insert a nickel (5 cents)
    i_nickel = 1;
    #10;
    i_nickel = 0;
    #10;

    // Test Case 2: Insert a dime (10 cents)
    i_dime = 1;
    #10;
    i_dime = 0;
    #10;

    // Test Case 3: Insert a quarter (25 cents)
    i_quarter = 1;
    #10;
    i_quarter = 0;
    #10;

    // Test Case 4: Insert nickel and dime (15 cents total)
    i_nickel = 1;
    #10;
    i_nickel = 0;
    i_dime = 1;
    #10;
    i_dime = 0;
    #10;

    // Test Case 5: Insert nickel, dime, and quarter (40 cents total)
    i_nickel = 1;
    #10;
    i_nickel = 0;
    i_dime = 1;
    #10;
    i_dime = 0;
    i_quarter = 1;
    #10;
    i_quarter = 0;
    #10;

    // Test Case 6: Reset FSM (no input)
    #20;

    // End simulation
    #50 $finish;
  end

  // Monitor the outputs
  always @(posedge i_clk) begin
    $display("%0t\t%b\t%b\t%b", $time, uut.state_q, o_soda, o_change);
  end

endmodule
