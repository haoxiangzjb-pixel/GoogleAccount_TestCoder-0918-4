object PatternMatchingExample {

  def procesarEntrada(obj: Any): String = obj match {
    case i: Int if i < 0 => s"Entero negativo: $i"
    case i: Int => s"Entero positivo o cero: $i"
    case s: String if s.isEmpty => "Cadena vacía"
    case s: String => s"Cadena: $s"
    case list: List[_] if list.isEmpty => "Lista vacía"
    case list: List[_] => s"Lista con ${list.length} elementos"
    case opt: Option[_] if opt.isEmpty => "Opción vacía"
    case opt: Option[_] => s"Opción con valor: ${opt.get}"
    case (a, b) => s"Tupla: ($a, $b)"
    case _ => "Tipo desconocido"
  }

  def evaluarDia(dia: String): String = dia.toLowerCase match {
    case "lunes" | "martes" | "miércoles" | "jueves" | "viernes" => "Día laboral"
    case "sábado" | "domingo" => "Fin de semana"
    case _ => "Día no válido"
  }

  def factorial(n: Int): Int = n match {
    case 0 | 1 => 1
    case x if x > 1 => x * factorial(x - 1)
    case _ => throw new IllegalArgumentException("Factorial no definido para números negativos")
  }

  def main(args: Array[String]): Unit = {
    println(procesarEntrada(42))
    println(procesarEntrada("Hola"))
    println(procesarEntrada(List(1, 2, 3)))
    println(procesarEntrada(None))
    println(procesarEntrada((10, "diez")))
    println(evaluarDia("Martes"))
    println(factorial(5))
  }
}
