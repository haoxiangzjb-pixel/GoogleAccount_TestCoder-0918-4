with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure parallel_messages_task is
   -- 定义任务类型
   task type Message_Task(Id : Integer);
   
   -- 创建任务实例
   task1 : Message_Task(Id => 1);
   task2 : Message_Task(Id => 2);
   task3 : Message_Task(Id => 3);

   -- 定义任务类型体
   task body Message_Task is
      package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
      Gen : Random_Int.Generator;
      Rand_Num : Integer;
   begin
      Random_Int.Reset(Gen);
      Rand_Num := Random_Int.Random(Gen);
      
      -- 每个任务打印不同的消息
      for I in 1..5 loop
         Rand_Num := (Rand_Num * 17 + 23) mod 1000; -- 简单的伪随机数生成
         Ada.Text_IO.Put_Line("Task " & Integer'Image(Id) & 
                              " - Message " & Integer'Image(I) & 
                              " - Random: " & Integer'Image(Rand_Num));
         
         -- 稍微延迟以允许其他任务运行
         delay 0.1;
      end loop;
   end Message_Task;

begin
   Ada.Text_IO.Put_Line("Starting parallel tasks...");
   
   -- 等待所有任务完成（主程序会自动等待所有任务完成）
   Ada.Text_IO.Put_Line("All tasks completed.");
end parallel_messages_task;