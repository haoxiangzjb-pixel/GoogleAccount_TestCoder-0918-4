with Ada.Text_IO; use Ada.Text_IO;

package body Math_Operations is

   function Add (A, B : Float) return Float is
   begin
      return A + B;
   end Add;

   function Subtract (A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;

   function Multiply (A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;

   function Divide (A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;

   function Power (Base, Exponent : Float) return Float is
   begin
      return Base ** Exponent;
   end Power;

   function Square_Root (X : Float) return Float is
   begin
      if X < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      return Sqrt(X);
   end Square_Root;

end Math_Operations;
