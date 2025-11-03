// Тестовая плата для D-триггера
`timescale 1ns / 1ps

module testbench_d_flipflop;
    
    // Объявление сигналов
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;
    
    // Инстанс модуля для тестирования
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );
    
    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10 нс
    end
    
    // Тестовая последовательность
    initial begin
        // Инициализация сигналов
        reset = 1;
        d = 0;
        
        // Сброс
        #10;
        reset = 0;
        
        // Тестирование различных значений D
        #10;
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        
        // Проверка сброса
        reset = 1;
        #10;
        reset = 0;
        
        // Еще несколько изменений D
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        
        // Завершение симуляции
        #20;
        $finish;
    end
    
    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", $time, reset, d, q, q_bar);
    end

endmodule