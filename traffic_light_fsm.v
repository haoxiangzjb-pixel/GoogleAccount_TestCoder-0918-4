// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// 1. GREEN_NS (Green North-South, Red East-West)
// 2. YELLOW_NS (Yellow North-South, Red East-West) 
// 3. GREEN_EW (Green East-West, Red North-South)
// 4. YELLOW_EW (Yellow East-West, Red North-South)

module traffic_light_fsm (
    input clk,
    input reset,
    output reg [2:0] ns_light,  // North-South lights: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] ew_light   // East-West lights: [2]=Red, [1]=Yellow, [0]=Green
);

    // Define states
    parameter IDLE = 3'b000,
              GREEN_NS = 3'b001,
              YELLOW_NS = 3'b010,
              GREEN_EW = 3'b011,
              YELLOW_EW = 3'b100;

    reg [2:0] current_state, next_state;

    // Clock divider to slow down the FSM transitions
    reg [23:0] counter;  // 24-bit counter for slower timing
    parameter COUNT_MAX = 24'd25000000; // Approximately 1 second at 25MHz clock

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 24'b0;
        end else begin
            if (counter >= COUNT_MAX) begin
                current_state <= next_state;
                counter <= 24'b0;
            end else begin
                counter <= counter + 1;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = GREEN_NS;
            GREEN_NS: next_state = YELLOW_NS;
            YELLOW_NS: next_state = GREEN_EW;
            GREEN_EW: next_state = YELLOW_EW;
            YELLOW_EW: next_state = GREEN_NS;
            default: next_state = IDLE;
        endcase
    end

    // Output logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b100;  // Red
            end
            GREEN_NS: begin
                ns_light = 3'b001;  // Green
                ew_light = 3'b100;  // Red
            end
            YELLOW_NS: begin
                ns_light = 3'b010;  // Yellow
                ew_light = 3'b100;  // Red
            end
            GREEN_EW: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b001;  // Green
            end
            YELLOW_EW: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b010;  // Yellow
            end
            default: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b100;  // Red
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

    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 20ns period = 50MHz
    end

    // Test sequence
    initial begin
        $display("Time, NS_Light, EW_Light");
        $monitor("%0t, NS=%b, EW=%b", $time, ns_light, ew_light);
        
        reset = 1;
        #50;
        reset = 0;
        
        #500000000;  // Run for a while to see multiple cycles
        $finish;
    end

endmodule