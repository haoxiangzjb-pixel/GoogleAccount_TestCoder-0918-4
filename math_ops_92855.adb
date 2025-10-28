-- Ada package for mathematical operations
package Math_Ops is
   -- Function to add two numbers
   function Add (A, B : in Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract (A, B : in Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply (A, B : in Float) return Float;
   
   -- Function to divide two numbers
   function Divide (A, B : in Float) return Float;
   
   -- Function to calculate power
   function Power (Base : in Float; Exponent : in Integer) return Float;
   
   -- Function to calculate square root
   function Square_Root (Value : in Float) return Float;
   
   -- Function to find maximum of two numbers
   function Max (A, B : in Float) return Float;
   
   -- Function to find minimum of two numbers
   function Min (A, B : in Float) return Float;
end Math_Ops;

-- Package body
package body Math_Ops is
   function Add (A, B : in Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract (A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply (A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide (A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power (Base : in Float; Exponent : in Integer) return Float is
      Result : Float := 1.0;
      Abs_Exp : Integer := Exponent;
   begin
      if Exponent < 0 then
         Abs_Exp := -Exponent;
         for I in 1 .. Abs_Exp loop
            Result := Result * Base;
         end loop;
         return 1.0 / Result;
      else
         for I in 1 .. Abs_Exp loop
            Result := Result * Base;
         end loop;
         return Result;
      end if;
   end Power;
   
   function Square_Root (Value : in Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.0001;
      New_X : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         loop
            New_X := 0.5 * (X + Value / X);
            exit when (if New_X > X then New_X - X else X - New_X) < Tolerance;
            X := New_X;
         end loop;
         return New_X;
      end if;
   end Square_Root;
   
   function Max (A, B : in Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min (A, B : in Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
end Math_Ops;