with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   task type Message_Task;
   
   -- 定义任务类型
   task type Message_Task is
      entry Start(Msg: String);
   end Message_Task;
   
   -- 任务实现
   task body Message_Task is
      My_Message : String(1..100);
      Msg_Length : Natural;
   begin
      accept Start(Msg: String) do
         My_Message(1..Msg'Length) := Msg;
         Msg_Length := Msg'Length;
      end Start;
      
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task message: " & My_Message(1..Msg_Length) & " (Iteration " & Integer'Image(I) & ")");
         delay 0.1;  -- 稍微延迟以展示并行性
      end loop;
   end Message_Task;
   
   -- 声明一些任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   
   -- 用于生成随机文件名的包
   subtype FileNameRange is Integer range 1..999999;
   package RandomNumber is new Ada.Numerics.Discrete_Random(FileNameRange);
   use RandomNumber;
   Gen : Generator;
   
   FileName : String := "random_";
   RandomNum : FileNameRange;
begin
   Reset(Gen);
   RandomNum := Random(Gen);
   
   -- 创建随机文件名
   declare
      use Ada.Text_IO;
      use Ada.Integer_Text_IO;
      Output_File : File_Type;
   begin
      FileName := FileName & Integer'Image(RandomNum) & ".adb";
      
      -- 启动任务
      Task1.Start("Hello from Task 1");
      Task2.Start("Greetings from Task 2");
      Task3.Start("Message from Task 3");
      
      Put_Line("All tasks started. Waiting for completion...");
   end;
end Parallel_Messages;