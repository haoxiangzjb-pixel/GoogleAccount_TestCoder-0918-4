trait Computavel {
  // Métodos abstratos (devem ser implementados pelas classes que usarem o trait)
  def valorBase: Double
  def calcularImposto(taxa: Double): Double

  // Método concreto com implementação padrão
  def calcularTotal(taxa: Double): Double = {
    valorBase + calcularImposto(taxa)
  }

  // Outro método concreto
  def descricao(): String = s"Valor base: R$ $valorBase"
}

// Classe exemplo implementando o trait
class Produto(val nome: String, val preco: Double) extends Computavel {
  override def valorBase: Double = preco

  override def calcularImposto(taxa: Double): Double = {
    preco * taxa
  }

  override def descricao(): String = {
    s"Produto: $nome, " + super.descricao()
  }
}

// Exemplo de uso
object Main extends App {
  val produto = new Produto("Notebook", 2500.0)
  println(produto.descricao())
  println(s"Total com imposto (10%): R$ ${produto.calcularTotal(0.10)}")
}
