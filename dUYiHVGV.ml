(* OCaml module encapsulating mathematical functions *)
module MathFunctions = struct
  (* Basic arithmetic operations *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then 
      failwith "Division by zero"
    else 
      x / y

  (* Power function for integers *)
  let rec power base exp =
    if exp < 0 then
      failwith "Negative exponent not supported for integer power"
    else if exp = 0 then
      1
    else
      base * power base (exp - 1)

  (* Square root using Newton's method *)
  let sqrt x =
    if x < 0.0 then
      failwith "Square root of negative number"
    else
      let rec iter guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 1e-9 then
          new_guess
        else
          iter new_guess
      in
      if x = 0.0 then 0.0 else iter 1.0

  (* Factorial *)
  let rec factorial n =
    if n < 0 then
      failwith "Factorial of negative number"
    else if n = 0 || n = 1 then
      1
    else
      n * factorial (n - 1)

  (* Greatest Common Divisor *)
  let rec gcd a b =
    if b = 0 then
      a
    else
      gcd b (a mod b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then
      0
    else
      abs (a * b) / (gcd a b)

  (* Absolute value *)
  let abs_value x = abs x

  (* Maximum of two values *)
  let max x y = if x > y then x else y

  (* Minimum of two values *)
  let min x y = if x < y then x else y

  (* Check if number is prime *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisor d =
        if d * d > n then true
        else if n mod d = 0 then false
        else check_divisor (d + 2)
      in
      check_divisor 3

  (* Fibonacci sequence *)
  let rec fibonacci n =
    if n <= 0 then 0
    else if n = 1 then 1
    else fibonacci (n - 1) + fibonacci (n - 2)
end

(* Example usage *)
let () =
  Printf.printf "Example calculations using MathFunctions module:\n";
  Printf.printf "5 + 3 = %d\n" (MathFunctions.add 5 3);
  Printf.printf "10 - 4 = %d\n" (MathFunctions.subtract 10 4);
  Printf.printf "6 * 7 = %d\n" (MathFunctions.multiply 6 7);
  Printf.printf "15 / 3 = %d\n" (MathFunctions.divide 15 3);
  Printf.printf "2^8 = %d\n" (MathFunctions.power 2 8);
  Printf.printf "sqrt(16.0) = %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "5! = %d\n" (MathFunctions.factorial 5);
  Printf.printf "gcd(48, 18) = %d\n" (MathFunctions.gcd 48 18);
  Printf.printf "lcm(12, 18) = %d\n" (MathFunctions.lcm 12 18);
  Printf.printf "is_prime(17) = %b\n" (MathFunctions.is_prime 17);
  Printf.printf "fibonacci(10) = %d\n" (MathFunctions.fibonacci 10)