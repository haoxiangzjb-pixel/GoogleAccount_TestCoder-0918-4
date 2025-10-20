package body Math_Pkg is
   function Add (A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   function Subtract (A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   function Multiply (A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   function Divide (A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power (A : Integer; B : Natural) return Integer is
      Result : Integer := 1;
      Temp_A : Integer := A;
      Temp_B : Natural := B;
   begin
      if B = 0 then
         return 1;
      end if;
      
      while Temp_B > 0 loop
         if Temp_B mod 2 = 1 then
            Result := Result * Temp_A;
         end if;
         Temp_A := Temp_A * Temp_A;
         Temp_B := Temp_B / 2;
      end loop;
      
      return Result;
   end Power;
   
   function Absolute_Value (A : Integer) return Integer is
   begin
      if A >= 0 then
         return A;
      else
         return -A;
      end if;
   end Absolute_Value;
   
   function Max (A, B : Integer) return Integer is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min (A, B : Integer) return Integer is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
   
   function Factorial (N : Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 1..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;
end Math_Pkg;