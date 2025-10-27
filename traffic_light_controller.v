// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input clk,
    input reset,
    output reg [2:0] NS_light,  // North-South light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] EW_light   // East-West light: [2]Red, [1]Yellow, [0]Green
);

// Define states
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,    // North-South Green, East-West Red
          NS_YELLOW = 3'b010,   // North-South Yellow, East-West Red
          EW_GREEN = 3'b011,    // North-South Red, East-West Green
          EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow

// State registers
reg [2:0] current_state, next_state;

// Counter for timing control
reg [23:0] counter;  // 24-bit counter for longer timing
parameter NS_GREEN_TIME = 24'd5000000;   // Time for NS Green (adjust as needed)
parameter YELLOW_TIME = 24'd1000000;     // Time for Yellow (adjust as needed)
parameter EW_GREEN_TIME = 24'd5000000;   // Time for EW Green (adjust as needed)

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 24'd0;
    end else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            counter <= 24'd0;  // Reset counter when state changes
        end else begin
            counter <= counter + 1;  // Increment counter each clock cycle
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: 
            if (!reset) next_state = NS_GREEN;
            else next_state = IDLE;
            
        NS_GREEN:
            if (counter >= NS_GREEN_TIME) next_state = NS_YELLOW;
            else next_state = NS_GREEN;
            
        NS_YELLOW:
            if (counter >= YELLOW_TIME) next_state = EW_GREEN;
            else next_state = NS_YELLOW;
            
        EW_GREEN:
            if (counter >= EW_GREEN_TIME) next_state = EW_YELLOW;
            else next_state = EW_GREEN;
            
        EW_YELLOW:
            if (counter >= YELLOW_TIME) next_state = NS_GREEN;
            else next_state = EW_YELLOW;
            
        default: next_state = IDLE;
    endcase
end

// Output logic
always @(*) begin
    case (current_state)
        NS_GREEN: begin
            NS_light = 3'b001;  // Green
            EW_light = 3'b100;  // Red
        end
        NS_YELLOW: begin
            NS_light = 3'b010;  // Yellow
            EW_light = 3'b100;  // Red
        end
        EW_GREEN: begin
            NS_light = 3'b100;  // Red
            EW_light = 3'b001;  // Green
        end
        EW_YELLOW: begin
            NS_light = 3'b100;  // Red
            EW_light = 3'b010;  // Yellow
        end
        default: begin
            NS_light = 3'b100;  // Default: Red for both
            EW_light = 3'b100;  // Red for both
        end
    endcase
end

endmodule