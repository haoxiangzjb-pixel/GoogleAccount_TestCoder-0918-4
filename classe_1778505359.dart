class Pessoa {
  String nome;
  int idade;

  // Construtor padrão
  Pessoa(this.nome, this.idade);

  // Construtor nomeado
  Pessoa.anonimo()
      : nome = 'Desconhecido',
        idade = 0;

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade)';
  }
}

void main() {
  var p1 = Pessoa('João', 25);
  var p2 = Pessoa.anonimo();

  print(p1);
  print(p2);
}
