// Тестовая плата для D-триггера
module dff_testbench;
  
  // Объявление сигналов
  reg clk;
  reg reset;
  reg d;
  wire q;
  
  // Инстанцирование тестируемого модуля (предполагаем, что он называется dff)
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10
  end
  
  // Тестирование
  initial begin
    // Инициализация
    reset = 1;
    d = 0;
    
    // Сброс
    #10;
    reset = 0;
    
    // Тестовые векторы
    #10 d = 1;      // Установка D в 1
    #10 d = 0;      // Установка D в 0
    #10 d = 1;      // Установка D в 1
    #10 d = 1;      // Поддержание D в 1
    #10 d = 0;      // Установка D в 0
    
    // Дополнительные тесты с reset
    #10 reset = 1;  // Сброс
    #10 reset = 0;
    #10 d = 1;
    #10 d = 0;
    
    // Завершение
    #20 $finish;
  end
  
  // Мониторинг сигналов
  initial begin
    $monitor("Time=%0t, CLK=%b, RESET=%b, D=%b, Q=%b", $time, clk, reset, d, q);
  end
  
endmodule