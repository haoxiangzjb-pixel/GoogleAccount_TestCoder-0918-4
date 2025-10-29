// Traffic Light Controller using Finite State Machine
// Designed with Verilog HDL

module traffic_light_fsm (
    input clk,          // System clock
    input reset,        // Reset signal (active high)
    output reg [2:0] ns_light,  // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West lights: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light FSM
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,    // North-South Green, East-West Red
              NS_YELLOW = 3'b010,   // North-South Yellow, East-West Red
              EW_GREEN = 3'b011,    // North-South Red, East-West Green
              EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow

    reg [2:0] current_state, next_state;
    
    // Timer for state duration
    reg [23:0] counter;  // 24-bit counter for timing
    parameter NS_GREEN_TIME = 24'd50000000;  // 50 million cycles (about 500ms with 100MHz clock)
    parameter NS_YELLOW_TIME = 24'd5000000;  // 5 million cycles (about 50ms with 100MHz clock)
    parameter EW_GREEN_TIME = 24'd50000000;  // 50 million cycles (about 500ms with 100MHz clock)
    parameter EW_YELLOW_TIME = 24'd5000000;  // 5 million cycles (about 50ms with 100MHz clock)

    // State register - synchronous reset
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 24'd0;  // Reset counter when changing state
            end else begin
                counter <= counter + 1;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                if (!reset) next_state = NS_GREEN;
                else next_state = IDLE;
            end
            
            NS_GREEN: begin
                if (counter >= NS_GREEN_TIME) next_state = NS_YELLOW;
                else next_state = NS_GREEN;
            end
            
            NS_YELLOW: begin
                if (counter >= NS_YELLOW_TIME) next_state = EW_GREEN;
                else next_state = NS_YELLOW;
            end
            
            EW_GREEN: begin
                if (counter >= EW_GREEN_TIME) next_state = EW_YELLOW;
                else next_state = EW_GREEN;
            end
            
            EW_YELLOW: begin
                if (counter >= EW_YELLOW_TIME) next_state = NS_GREEN;
                else next_state = EW_YELLOW;
            end
            
            default: next_state = IDLE;
        endcase
    end

    // Output logic - set light states based on current state
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b100;  // East-West: Red
            end
            
            NS_GREEN: begin
                ns_light = 3'b001;  // North-South: Green
                ew_light = 3'b100;  // East-West: Red
            end
            
            NS_YELLOW: begin
                ns_light = 3'b010;  // North-South: Yellow
                ew_light = 3'b100;  // East-West: Red
            end
            
            EW_GREEN: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b001;  // East-West: Green
            end
            
            EW_YELLOW: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b010;  // East-West: Yellow
            end
            
            default: begin
                ns_light = 3'b100;  // Default: Red
                ew_light = 3'b100;  // Default: Red
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        $display("Time, NS_Light, EW_Light, State Description");
        $monitor("%0t, NS:%b, EW:%b", $time, ns_light, ew_light);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for several cycles
        #600;
        
        $finish;
    end
endmodule