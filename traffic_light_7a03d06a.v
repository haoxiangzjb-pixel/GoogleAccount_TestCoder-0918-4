// 交通灯状态机控制模块
// 状态：S0(南北绿/东西红) -> S1(南北黄/东西红) -> S2(南北红/东西绿) -> S3(南北红/东西黄) -> S0

module traffic_light (
    input wire clk,           // 时钟信号
    input wire rst_n,         // 异步复位，低电平有效
    output reg [2:0] ns_light, // 南北方向灯：[2]=绿, [1]=黄, [0]=红
    output reg [2:0] ew_light  // 东西方向灯：[2]=绿, [1]=黄, [0]=红
);

    // 状态定义
    localparam S0 = 2'b00;    // 南北绿灯，东西红灯
    localparam S1 = 2'b01;    // 南北黄灯，东西红灯
    localparam S2 = 2'b10;    // 南北红灯，东西绿灯
    localparam S3 = 2'b11;    // 南北红灯，东西黄灯

    reg [1:0] current_state;
    reg [1:0] next_state;
    
    // 计数器用于状态切换定时（简化示例，实际可根据需要调整）
    reg [31:0] counter;
    localparam COUNT_MAX = 32'd100000000; // 根据时钟频率调整时间

    // 时序逻辑：状态寄存器
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= S0;
        else
            current_state <= next_state;
    end

    // 时序逻辑：输出逻辑
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            ns_light <= 3'b001; // 红灯
            ew_light <= 3'b100; // 绿灯
        end else begin
            case (current_state)
                S0: begin
                    ns_light <= 3'b001; // 绿
                    ew_light <= 3'b100; // 红
                end
                S1: begin
                    ns_light <= 3'b010; // 黄
                    ew_light <= 3'b100; // 红
                end
                S2: begin
                    ns_light <= 3'b100; // 红
                    ew_light <= 3'b001; // 绿
                end
                S3: begin
                    ns_light <= 3'b100; // 红
                    ew_light <= 3'b010; // 黄
                end
                default: begin
                    ns_light <= 3'b001;
                    ew_light <= 3'b100;
                end
            endcase
        end
    end

    // 时序逻辑：计数器
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            counter <= 32'd0;
        else if (counter >= COUNT_MAX - 1)
            counter <= 32'd0;
        else
            counter <= counter + 1'b1;
    end

    // 组合逻辑：次态逻辑
    always @(*) begin
        next_state = current_state;
        if (counter == COUNT_MAX - 1) begin
            case (current_state)
                S0: next_state = S1;
                S1: next_state = S2;
                S2: next_state = S3;
                S3: next_state = S0;
                default: next_state = S0;
            endcase
        end
    end

endmodule
