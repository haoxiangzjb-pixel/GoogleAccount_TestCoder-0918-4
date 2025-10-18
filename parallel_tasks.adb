with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Tasks is
   package Random_Names is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Names;
   
   Gen : Generator;
   
   task type Worker_Task;
   type Task_Access is access Worker_Task;
   
   task body Worker_Task is
      Task_Id : Integer;
      Random_Name : String := "Task_";
   begin
      -- Generate a random ID for this task
      Task_Id := Random(Gen);
      Put_Line("Worker task " & Integer'Image(Task_Id) & " is starting.");
      
      for I in 1..5 loop
         Put_Line("Task" & Integer'Image(Task_Id) & " - Message " & Integer'Image(I));
         delay 0.5;  -- Small delay to allow other tasks to run
      end loop;
      
      Put_Line("Worker task " & Integer'Image(Task_Id) & " is terminating.");
   end Worker_Task;
   
   -- Create multiple tasks
   T1 : Task_Access := new Worker_Task;
   T2 : Task_Access := new Worker_Task;
   T3 : Task_Access := new Worker_Task;

begin
   Reset(Gen);  -- Initialize the random number generator
   
   Put_Line("Main program waiting for tasks to complete...");
   
   -- Wait for tasks to complete by deallocating them
   delay 5.0; -- Give tasks time to complete
   
   Put_Line("All tasks completed.");
end Parallel_Tasks;