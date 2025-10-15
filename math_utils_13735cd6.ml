(* OCaml模块封装数学函数 *)
module MathFunctions = struct

  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else -.x

  (* 计算两数的最大值 *)
  let max a b = if a >= b then a else b

  (* 计算两数的最小值 *)
  let min a b = if a <= b then a else b

  (* 计算幂运算 *)
  let power base exponent = base ** exponent

  (* 计算平方根 *)
  let sqrt x = if x >= 0.0 then sqrt x else 0.0

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then 0 else fact 1 n

  (* 计算圆的面积 *)
  let circle_area radius = 3.141592653589793 *. (square radius)

  (* 计算圆的周长 *)
  let circle_circumference radius = 2.0 *. 3.141592653589793 *. radius

  (* 计算两点之间的距离 *)
  let distance x1 y1 x2 y2 = sqrt (((x2 -. x1) ** 2.0) +. ((y2 -. y1) ** 2.0))

  (* 将角度转换为弧度 *)
  let degrees_to_radians degrees = degrees *. (3.141592653589793 /. 180.0)

  (* 将弧度转换为角度 *)
  let radians_to_degrees radians = radians *. (180.0 /. 3.141592653589793)

end

(* 示例用法 *)
let () =
  print_endline "数学函数模块示例:";
  Printf.printf "2的平方: %f\n" (MathFunctions.square 2.0);
  Printf.printf "3的立方: %f\n" (MathFunctions.cube 3.0);
  Printf.printf "最大值(5, 10): %f\n" (MathFunctions.max 5.0 10.0);
  Printf.printf "16的平方根: %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "5的阶乘: %d\n" (MathFunctions.factorial 5);
  Printf.printf "半径为3的圆面积: %f\n" (MathFunctions.circle_area 3.0);
  Printf.printf "90度的弧度值: %f\n" (MathFunctions.degrees_to_radians 90.0)