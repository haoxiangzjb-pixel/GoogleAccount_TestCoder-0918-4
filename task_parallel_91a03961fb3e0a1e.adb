with Ada.Text_IO;
with Ada.Integer_Text_IO;

procedure Task_Parallel_91a03961fb3e0a1e is
   -- 定义任务类型
   task type Message_Task(Id : Integer);

   -- 任务实现
   task body Message_Task is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task" & Integer'Image(Id) & " says: Hello from parallel task! (Iteration" & Integer'Image(I) & ")");
         delay 0.2;  -- 延迟以展示并行性
      end loop;
   end Message_Task;

   -- 创建任务实例
   Task1 : Message_Task(1);
   Task2 : Message_Task(2);
   Task3 : Message_Task(3);

begin
   Ada.Text_IO.Put_Line("Main program: All tasks started.");
   delay 1.5; -- 等待任务完成
   Ada.Text_IO.Put_Line("Main program: All tasks completed.");
end Task_Parallel_91a03961fb3e0a1e;