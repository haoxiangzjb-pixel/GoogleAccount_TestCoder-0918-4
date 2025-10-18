with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Task_Example is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Int;
   
   Gen : Random_Int.Generator;

   task type Worker_Task(Id : Integer);
   type Worker_Access is access Worker_Task;

   task body Worker_Task is
      Delay_Time : Integer;
   begin
      -- 生成随机延迟时间
      Delay_Time := Random(Gen) mod 5 + 1;
      
      -- 打印消息
      Put_Line("Task " & Integer'Image(Id) & " is starting...");
      
      -- 延迟一段时间以模拟工作
      delay Duration(Delay_Time);
      
      Put_Line("Task " & Integer'Image(Id) & " completed after" & 
               Integer'Image(Delay_Time) & " seconds.");
   end Worker_Task;

   -- 创建多个任务
   Task_1 : aliased Worker_Task(1);
   Task_2 : aliased Worker_Task(2);
   Task_3 : aliased Worker_Task(3);

begin
   Put_Line("Main program started.");
   Put_Line("Creating parallel tasks...");
   
   -- 初始化随机数生成器
   Reset(Gen);
   
   -- 等待所有任务完成
   Put_Line("Waiting for tasks to complete...");
   
   -- 由于任务在程序结束前会自动等待完成，这里只需输出完成信息
   Put_Line("All tasks completed. Program terminating.");
end Parallel_Task_Example;