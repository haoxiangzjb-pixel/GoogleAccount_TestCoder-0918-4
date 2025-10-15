with Ada.Text_IO;
with Ada.Integer_Text_IO;

procedure task_parallel_demo is
   -- 定义任务类型
   task type Worker_Task;
   
   -- 创建任务实例
   Worker1 : Worker_Task;
   Worker2 : Worker_Task;
   Worker3 : Worker_Task;

   -- 定义任务类型体
   task body Worker_Task is
      Local_Id : constant Integer := Worker_Task'Identity;
      Counter : Integer := 0;
   begin
      for I in 1..3 loop
         Counter := Counter + 1;
         Ada.Text_IO.Put_Line("Parallel Task Processing - Iteration " & Integer'Image(I) & 
                              " - Counter: " & Integer'Image(Counter));
         delay 0.2; -- 延迟以便观察并行性
      end loop;
      
      Ada.Text_IO.Put_Line("Worker task completed its work.");
   end Worker_Task;

begin
   Ada.Text_IO.Put_Line("Main program starting parallel tasks...");
   delay 0.5; -- 给任务一些时间来执行
   Ada.Text_IO.Put_Line("Main program ending.");
end task_parallel_demo;