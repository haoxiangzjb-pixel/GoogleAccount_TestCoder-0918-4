with Ada.Text_IO; use Ada.Text_IO;
with Ada.Calendar; use Ada.Calendar;

procedure Concurrent_Messages_7894 is
   task type Printer_Task (Id : Integer);
   
   task body Printer_Task is
      Start_Time : Time := Clock;
      Current_Time : Time;
   begin
      for I in 1..5 loop
         Current_Time := Clock;
         Put_Line("Task" & Integer'Image(Id) & " - Message " & Integer'Image(I) & 
                  " at " & Duration'Image(Current_Time - Start_Time) & "s");
         delay 0.2;
      end loop;
      Current_Time := Clock;
      Put_Line("Task" & Integer'Image(Id) & " completed at " & 
               Duration'Image(Current_Time - Start_Time) & "s");
   end Printer_Task;
   
   -- Create three concurrent tasks
   T1 : Printer_Task(1);
   T2 : Printer_Task(2);
   T3 : Printer_Task(3);

begin
   Put_Line("Main program started.");
   delay 2.0;
   Put_Line("Main program ending.");
end Concurrent_Messages_7894;