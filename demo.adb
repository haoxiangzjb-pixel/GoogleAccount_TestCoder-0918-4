with Random_Math_Pkg; use Random_Math_Pkg;
with Ada.Text_IO; use Ada.Text_IO;

procedure Demo is
   Result : Integer;
begin
   Put_Line("Demonstrating Math_Operations package:");
   
   Result := Add(5, 3);
   Put_Line("5 + 3 = " & Integer'Image(Result));
   
   Result := Subtract(10, 4);
   Put_Line("10 - 4 = " & Integer'Image(Result));
   
   Result := Multiply(6, 7);
   Put_Line("6 * 7 = " & Integer'Image(Result));
   
   Result := Divide(20, 4);
   Put_Line("20 / 4 = " & Integer'Image(Result));
   
   Result := Power(2, 8);
   Put_Line("2 ^ 8 = " & Integer'Image(Result));
   
   Result := Factorial(5);
   Put_Line("5! = " & Integer'Image(Result));
   
   Result := Modulo(17, 5);
   Put_Line("17 mod 5 = " & Integer'Image(Result));
   
   Put_Line("Absolute value of -42 = " & Integer'Image(Absolute_Value(-42)));
   
   Put_Line("Square root of 16 = " & Float'Image(Square_Root(16)));
end Demo;