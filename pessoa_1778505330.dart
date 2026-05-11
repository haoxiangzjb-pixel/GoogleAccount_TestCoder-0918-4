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
