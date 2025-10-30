# Classe base (superclasse)
class Animal
  def initialize(nome)
    @nome = nome
  end

  def falar
    puts "#{@nome} está fazendo um som"
  end

  def apresentar
    puts "Este é um animal chamado #{@nome}"
  end
end

# Classe derivada (subclasse) que herda de Animal
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o construtor da classe pai
    @raca = raca
  end

  # Sobrescrita do método falar da classe pai
  def falar
    puts "#{@nome} está latindo!"
  end

  # Método adicional específico da subclasse
  def mostrar_raca
    puts "#{@nome} é da raça #{@raca}"
  end
end

# Exemplo de uso
puts "=== Testando herança e sobrescrita ==="
cachorro = Cachorro.new("Rex", "Labrador")
cachorro.apresentar        # Método herdado da classe Animal
cachorro.falar             # Método sobrescrito em Cachorro
cachorro.mostrar_raca      # Método específico de Cachorro