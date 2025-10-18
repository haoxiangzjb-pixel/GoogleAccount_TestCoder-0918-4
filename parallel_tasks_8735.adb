with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Task_Identification;

procedure parallel_tasks_8735 is

   task type Printer_Task;
   
   task body Printer_Task is
      Task_Id : Ada.Task_Identification.Task_Id := Ada.Task_Identification.Current_Task;
      Task_Name : String := Ada.Task_Identification.Image(Task_Id);
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & Task_Name & " printing message " & Integer'Image(I));
         delay 0.1;  -- 延迟0.1秒
      end loop;
   end Printer_Task;
   
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Ada.Text_IO.Put_Line("Main program started");
   
   -- 等待所有任务完成
   delay 2.0;
   
   Ada.Text_IO.Put_Line("Main program finished");
end parallel_tasks_8735;