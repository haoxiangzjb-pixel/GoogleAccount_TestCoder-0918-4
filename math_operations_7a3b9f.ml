(* OCaml module for mathematical operations *)
module MathOps = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* Power and root operations *)
  let power base exponent = base ** exponent
  let square x = x *. x
  let cube x = x *. x *. x
  let square_root x = 
    if x < 0.0 then
      failwith "Square root of negative number"
    else
      sqrt x

  (* Trigonometric functions *)
  let sine x = sin x
  let cosine x = cos x
  let tangent x = tan x
  let arcsine x = 
    if x < -1.0 || x > 1.0 then
      failwith "Arcsine input must be between -1 and 1"
    else
      asin x
  let arccosine x = 
    if x < -1.0 || x > 1.0 then
      failwith "Arccosine input must be between -1 and 1"
    else
      acos x
  let arctangent x = atan x

  (* Logarithmic functions *)
  let natural_log x = 
    if x <= 0.0 then
      failwith "Logarithm input must be positive"
    else
      log x
  let log_base base x = 
    if x <= 0.0 || base <= 0.0 || base = 1.0 then
      failwith "Invalid input for logarithm"
    else
      log x /. log base
  let log10 x = 
    if x <= 0.0 then
      failwith "Logarithm input must be positive"
    else
      log10 x

  (* Absolute value and sign *)
  let absolute x = abs_float x
  let sign x = 
    if x > 0.0 then 1.0
    else if x < 0.0 then -1.0
    else 0.0

  (* Maximum and minimum *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* Constants *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536
end