(* Tipo algebraico para representar formas geométricas *)

type shape =
  | Circle of float                    (* Círculo con radio *)
  | Rectangle of float * float         (* Rectángulo con base y altura *)
  | Triangle of float * float * float  (* Triángulo con sus tres lados *)
  | Polygon of (float * float) list    (* Polígono definido por una lista de vértices *)

(* Función para calcular el área de una forma *)
let area (s : shape) : float =
  match s with
  | Circle r ->
      if r < 0.0 then invalid_arg "El radio no puede ser negativo"
      else Float.pi *. r *. r
  | Rectangle (b, h) ->
      if b < 0.0 || h < 0.0 then invalid_arg "Las dimensiones no pueden ser negativas"
      else b *. h
  | Triangle (a, b, c) ->
      (* Fórmula de Herón *)
      let s = (a +. b +. c) /. 2.0 in
      let area_sq = s *. (s -. a) *. (s -. b) *. (s -. c) in
      if area_sq < 0.0 then invalid_arg "Lados inválidos para un triángulo"
      else sqrt area_sq
  | Polygon vertices ->
      (* Algoritmo del área del polígono (fórmula del shoelace) *)
      let rec shoelace acc = function
        | [] | [_] -> acc
        | (x1, y1) :: (x2, y2) :: rest ->
            shoelace (acc +. (x1 *. y2 -. x2 *. y1)) ((x2, y2) :: rest)
      in
      match vertices with
      | [] | [_] | [_; _] -> 0.0
      | (first :: _) as all ->
          let sum = shoelace 0.0 (all @ [first]) in
          abs_float sum /. 2.0

(* Función para calcular el perímetro de una forma *)
let perimeter (s : shape) : float =
  match s with
  | Circle r ->
      if r < 0.0 then invalid_arg "El radio no puede ser negativo"
      else 2.0 *. Float.pi *. r
  | Rectangle (b, h) ->
      if b < 0.0 || h < 0.0 then invalid_arg "Las dimensiones no pueden ser negativas"
      else 2.0 *. (b +. h)
  | Triangle (a, b, c) ->
      if a < 0.0 || b < 0.0 || c < 0.0 then invalid_arg "Los lados no pueden ser negativos"
      else a +. b +. c
  | Polygon vertices ->
      (* Suma de distancias entre vértices consecutivos *)
      let dist (x1, y1) (x2, y2) = sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0) in
      let rec calc_perimeter acc = function
        | [] | [_] -> acc
        | p1 :: p2 :: rest ->
            calc_perimeter (acc +. dist p1 p2) (p2 :: rest)
      in
      match vertices with
      | [] | [_] -> 0.0
      | (first :: _) as all ->
          let closed = all @ [first] in
          calc_perimeter 0.0 closed

(* Ejemplos de uso *)
let () =
  let c = Circle 5.0 in
  let r = Rectangle (4.0, 6.0) in
  let t = Triangle (3.0, 4.0, 5.0) in
  let p = Polygon [(0.0, 0.0); (4.0, 0.0); (4.0, 3.0); (0.0, 3.0)] in
  
  Printf.printf "Círculo (radio=5): Área=%.2f, Perímetro=%.2f\n" (area c) (perimeter c);
  Printf.printf "Rectángulo (4x6): Área=%.2f, Perímetro=%.2f\n" (area r) (perimeter r);
  Printf.printf "Triángulo (3-4-5): Área=%.2f, Perímetro=%.2f\n" (area t) (perimeter t);
  Printf.printf "Polígono (4 vértices): Área=%.2f, Perímetro=%.2f\n" (area p) (perimeter p)
