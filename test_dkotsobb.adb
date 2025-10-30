with dkotsobb; use dkotsobb;
with Ada.Text_IO; use Ada.Text_IO;

procedure test_dkotsobb is
   Result : Integer;
begin
   Put_Line("Testing the dkotsobb math package:");
   
   Result := Add(5, 3);
   Put_Line("5 + 3 = " & Integer'Image(Result));
   
   Result := Subtract(10, 4);
   Put_Line("10 - 4 = " & Integer'Image(Result));
   
   Result := Multiply(6, 7);
   Put_Line("6 * 7 = " & Integer'Image(Result));
   
   Put_Line("5 ^ 3 = " & Integer'Image(Power(5, 3)));
   
   Put_Line("Factorial of 5 = " & Natural'Image(Factorial(5)));
   
   Put_Line("Max of 15 and 23 = " & Integer'Image(Max(15, 23)));
   
   Put_Line("Min of 15 and 23 = " & Integer'Image(Min(15, 23)));
   
   Put_Line("Is 17 prime? " & Boolean'Image(Is_Prime(17)));
   
   Put_Line("Absolute value of -42 = " & Integer'Image(Absolute_Value(-42)));
   
   Put_Line("Division of 15 by 3 = " & Float'Image(Divide(15, 3)));
end test_dkotsobb;