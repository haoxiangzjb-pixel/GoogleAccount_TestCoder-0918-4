with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification; use Ada.Task_Identification;

procedure Parallel_Tasks is
   task type Printer_Task;
   type Task_Ptr is access Printer_Task;
   
   task body Printer_Task is
   begin
      for I in 1..5 loop
         Put_Line("Task " & Image(Current_Task) & " printing message " & Integer'Image(I));
         delay 0.1;  -- 短暂延迟以展示并行性
      end loop;
   end Printer_Task;
   
   -- 创建多个任务
   Task1 : aliased Printer_Task;
   Task2 : aliased Printer_Task;
   Task3 : aliased Printer_Task;
begin
   Put_Line("Starting parallel tasks...");
   
   -- 主任务等待所有子任务完成
   null; -- 实际上任务会在程序结束时自动完成
end Parallel_Tasks;