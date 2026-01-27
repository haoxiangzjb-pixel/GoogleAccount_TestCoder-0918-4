package Math_Operations is

   function Add (A, B : Float) return Float;
   pragma Inline (Add);

   function Subtract (A, B : Float) return Float;
   pragma Inline (Subtract);

   function Multiply (A, B : Float) return Float;
   pragma Inline (Multiply);

   function Divide (A, B : Float) return Float;
   pragma Inline (Divide);

   function Power (Base, Exponent : Float) return Float;
   pragma Inline (Power);

   function Square_Root (X : Float) return Float;
   pragma Inline (Square_Root);

end Math_Operations;
