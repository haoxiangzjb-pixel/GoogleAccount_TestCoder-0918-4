(* Tipo algebraico para representar formas geométricas *)
type forma =
  | Circulo of float          (* Radio *)
  | Rectangulo of float * float  (* Base y altura *)
  | Triangulo of float * float * float  (* Lados a, b, c *)
  | Poligono of (float * float) list  (* Lista de vértices (x, y) *)

(* Función para calcular el área de una forma *)
let area (f : forma) : float =
  match f with
  | Circulo r ->
      Float.pi *. r *. r
  | Rectangulo (b, h) ->
      b *. h
  | Triangulo (a, b, c) ->
      (* Fórmula de Herón *)
      let s = (a +. b +. c) /. 2.0 in
      sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
  | Poligono vertices ->
      (* Fórmula del área de Gauss para polígonos simples *)
      let n = List.length vertices in
      if n < 3 then 0.0
      else
        let rec suma_area acc i =
          if i >= n then acc
          else
            let (x1, y1) = List.nth vertices i in
            let (x2, y2) = List.nth vertices ((i + 1) mod n) in
            suma_area (acc +. (x1 *. y2 -. x2 *. y1)) (i + 1)
        in
        abs_float (suma_area 0.0 0) /. 2.0

(* Función para calcular el perímetro de una forma *)
let perimetro (f : forma) : float =
  match f with
  | Circulo r ->
      2.0 *. Float.pi *. r
  | Rectangulo (b, h) ->
      2.0 *. (b +. h)
  | Triangulo (a, b, c) ->
      a +. b +. c
  | Poligono vertices ->
      let n = List.length vertices in
      if n < 2 then 0.0
      else
        let rec suma_perimetro acc i =
          if i >= n then acc
          else
            let (x1, y1) = List.nth vertices i in
            let (x2, y2) = List.nth vertices ((i + 1) mod n) in
            let dist = sqrt ((x2 -. x1) *. (x2 -. x1) +. (y2 -. y1) *. (y2 -. y1)) in
            suma_perimetro (acc +. dist) (i + 1)
        in
        suma_perimetro 0.0 0

(* Ejemplos de uso *)
let () =
  let c = Circulo 5.0 in
  let r = Rectangulo (4.0, 6.0) in
  let t = Triangulo (3.0, 4.0, 5.0) in
  let p = Poligono [(0.0, 0.0); (4.0, 0.0); (4.0, 3.0); (0.0, 3.0)] in
  
  Printf.printf "Círculo (radio=5): Área=%.2f, Perímetro=%.2f\n" (area c) (perimetro c);
  Printf.printf "Rectángulo (4x6): Área=%.2f, Perímetro=%.2f\n" (area r) (perimetro r);
  Printf.printf "Triángulo (3,4,5): Área=%.2f, Perímetro=%.2f\n" (area t) (perimetro t);
  Printf.printf "Polígono: Área=%.2f, Perímetro=%.2f\n" (area p) (perimetro p)
