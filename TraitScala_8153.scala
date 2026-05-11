// Trait Scala com métodos abstratos e concretos
trait ProcessadorDados {
  // Método abstrato: deve ser implementado pelas classes que usarem o trait
  def processar(dados: String): String

  // Método abstrato com parâmetro adicional
  def validar(entrada: String): Boolean

  // Método concreto: implementação padrão fornecida pelo trait
  def logProcessamento(dados: String): Unit = {
    println(s"[LOG] Processando: $dados")
  }

  // Método concreto que usa métodos abstratos
  def executarPipeline(entrada: String): Option[String] = {
    if (validar(entrada)) {
      logProcessamento(entrada)
      Some(processar(entrada))
    } else {
      println("[ERRO] Validação falhou")
      None
    }
  }

  // Método concreto com implementação padrão
  def obterMetadata(): Map[String, String] = {
    Map(
      "tipo" -> "ProcessadorDados",
      "versao" -> "1.0.0"
    )
  }
}

// Exemplo de classe que implementa o trait
class ProcessadorTexto extends ProcessadorDados {
  override def processar(dados: String): String = {
    dados.toUpperCase
  }

  override def validar(entrada: String): Boolean = {
    entrada.nonEmpty && entrada.length <= 1000
  }
}

// Exemplo de uso
object Main extends App {
  val processador = new ProcessadorTexto()
  
  println("Metadata: " + processador.obterMetadata())
  
  val resultado = processador.executarPipeline("hello world")
  resultado.foreach(r => println(s"Resultado: $r"))
  
  processador.executarPipeline("") // Deve falhar na validação
}
