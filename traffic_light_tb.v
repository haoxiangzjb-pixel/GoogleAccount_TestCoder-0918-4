// Testbench for Traffic Light Controller
module traffic_light_tb;

    // Inputs
    reg clk;
    reg reset;
    
    // Outputs
    wire [2:0] ns_light;  // North-South light: [2]=Red, [1]=Yellow, [0]=Green
    wire [2:0] ew_light;  // East-West light: [2]=Red, [1]=Yellow, [0]=Green
    
    // Instantiate the Unit Under Test (UUT)
    traffic_light_controller uut (
        .clk(clk), 
        .reset(reset), 
        .ns_light(ns_light), 
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a period to observe state transitions
        #15000000;  // Run for enough time to see multiple cycles
        
        // Display final values
        $display("Final state - NS: %b, EW: %b", ns_light, ew_light);
        
        $finish;
    end
    
    // Monitor state changes
    initial begin
        $monitor("Time=%0t, Reset=%b, NS_Light=%b(%s), EW_Light=%b(%s)", 
                 $time, reset,
                 ns_light, 
                 (ns_light == 3'b001) ? "GREEN" : 
                 (ns_light == 3'b010) ? "YELLOW" : 
                 (ns_light == 3'b100) ? "RED" : "UNKNOWN",
                 ew_light,
                 (ew_light == 3'b001) ? "GREEN" : 
                 (ew_light == 3'b010) ? "YELLOW" : 
                 (ew_light == 3'b100) ? "RED" : "UNKNOWN");
    end

endmodule