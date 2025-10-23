// Testbench for D Flip-Flop
`timescale 1ns / 1ps

module dff_testbench;
  
  // Declaration of signals
  reg clk;
  reg reset;
  reg d;
  wire q;
  wire q_bar;
  
  // Instantiate the D Flip-Flop module
  // Note: This assumes a DFF module named 'dff' exists with inputs clk, reset, d and outputs q, q_bar
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units to get 10ns period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles with reset active
    #15;
    
    // Deactivate reset
    reset = 0;
    
    // Apply test vectors
    #10 d = 1;    // Set D to 1 at posedge of clock
    #20 d = 0;    // Set D to 0 after some cycles
    #20 d = 1;    // Set D to 1 again
    #20 d = 0;    // Set D to 0 again
    
    // Finish simulation
    #20 $finish;
  end
  
  // Monitor important signals
  initial begin
    $monitor("Time=%0t, CLK=%b, RESET=%b, D=%b, Q=%b, Q_BAR=%b", $time, clk, reset, d, q, q_bar);
  end

endmodule