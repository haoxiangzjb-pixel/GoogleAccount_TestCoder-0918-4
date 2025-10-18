with Ada.Text_IO; use Ada.Text_IO;

procedure Task_Parallel_Demo is
   task type Message_Task;
   
   task body Message_Task is
   begin
      for I in 1..3 loop
         Put_Line("Parallel task executing - Message " & Integer'Image(I));
         delay 0.3;
      end loop;
      Put_Line("Parallel task completed.");
   end Message_Task;
   
   -- Create multiple parallel tasks
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- Main thread also prints messages to show parallelism
   for I in 1..3 loop
      Put_Line("Main thread executing - Message " & Integer'Image(I));
      delay 0.5;
   end loop;
   
   Put_Line("Main procedure completed.");
end Task_Parallel_Demo;