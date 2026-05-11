object PatternMatchingExample {

  // Función que usa pattern matching para procesar diferentes tipos de datos
  def procesarEntrada(entrada: Any): String = entrada match {
    case n: Int => s"Es un número entero: $n"
    case s: String => s"Es una cadena: '$s'"
    case l: List[_] => s"Es una lista con ${l.length} elementos"
    case Some(x) => s"Es un Option con valor: $x"
    case None => "Es un Option vacío"
    case (a, b) => s"Es una tupla: ($a, $b)"
    case _ => "Es un tipo desconocido"
  }

  // Función para evaluar días de la semana usando pattern matching
  def evaluarDia(dia: String): String = dia match {
    case "lunes" | "martes" | "miércoles" | "jueves" | "viernes" =>
      "Día laborable"
    case "sábado" | "domingo" =>
      "Fin de semana"
    case _ =>
      "Día no válido"
  }

  // Función recursiva con pattern matching para calcular factorial
  def factorial(n: Int): Int = n match {
    case 0 | 1 => 1
    case _ => n * factorial(n - 1)
  }

  def main(args: Array[String]): Unit = {
    println(procesarEntrada(42))
    println(procesarEntrada("Hola Scala"))
    println(procesarEntrada(List(1, 2, 3)))
    println(procesarEntrada(Some(100)))
    println(procesarEntrada(None))
    println(procesarEntrada((5, "cinco")))
    
    println(evaluarDia("lunes"))
    println(evaluarDia("sábado"))
    
    println(s"Factorial de 5: ${factorial(5)}")
  }
}
