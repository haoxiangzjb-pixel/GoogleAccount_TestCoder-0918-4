with Ada.Text_IO;
with Ada.Integer_Text_IO;

procedure DGpK8n0YGMRvmgoE is
   task type Random_Message_Task;
   
   Task1 : Random_Message_Task;
   Task2 : Random_Message_Task;
   Task3 : Random_Message_Task;

   task body Random_Message_Task is
      Message_Count : Integer := 0;
   begin
      for I in 1..4 loop
         Message_Count := Message_Count + 1;
         Ada.Text_IO.Put_Line("Random Message from Parallel Task - " & 
                              "Iteration: " & Integer'Image(I) & 
                              ", Count: " & Integer'Image(Message_Count));
         delay 0.15;
      end loop;
   end Random_Message_Task;

begin
   Ada.Text_IO.Put_Line("Starting parallel tasks with random messages...");
   delay 0.8;
   Ada.Text_IO.Put_Line("All tasks finished.");
end DGpK8n0YGMRvmgoE;