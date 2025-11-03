with Ada.Text_IO;
with Ada.Calendar;
with Ada.Numerics.Float_Random;

procedure Parallel_Messages is
   package TIO renames Ada.Text_IO;
   package FA renames Ada.Numerics.Float_Random;
   
   task type Message_Task;
   
   task body Message_Task is
      Seed: FA.Generator;
      Rand_Delay: Duration;
   begin
      -- Generate a random delay between 0.1 and 1.0 seconds
      Rand_Delay := Duration(FA.Random(Seed) * 0.9) + 0.1;
      
      delay Rand_Delay;
      
      TIO.Put_Line("Hello from task " & Message_Task'Image(Message_Task'Identity) & 
                   " with delay " & Duration'Image(Rand_Delay) & " seconds");
   end Message_Task;
   
   -- Create multiple tasks
   Task1: Message_Task;
   Task2: Message_Task;
   Task3: Message_Task;
   Task4: Message_Task;
   Task5: Message_Task;

begin
   TIO.Put_Line("Main program started");
   
   -- Wait for all tasks to complete
   null; -- Tasks will complete on their own
   
   TIO.Put_Line("Main program ending");
end Parallel_Messages;