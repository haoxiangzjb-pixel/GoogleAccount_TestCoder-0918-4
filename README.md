# Programa Haskell: Leitura de Entrada e Salvamento em Arquivo com Nome Aleatório

Este projeto contém um programa Haskell que lê entrada do usuário e salva em um arquivo com nome aleatório.

## Funcionalidade

O programa:
1. Solicita ao usuário que digite seu texto
2. Lê todas as entradas do usuário até encontrar EOF (Ctrl+D no Linux/Mac ou Ctrl+Z no Windows)
3. Gera um nome de arquivo aleatório combinando timestamp e um número aleatório
4. Salva o conteúdo digitado no arquivo com nome gerado
5. Informa ao usuário o nome do arquivo salvo

## Estrutura do Nome do Arquivo

O nome do arquivo é gerado no formato: `entrada_YYYYMMDD_HHMMSS_RRRR.txt`
- `YYYYMMDD_HHMMSS`: Timestamp atual (ano, mês, dia, hora, minuto, segundo)
- `RRRR`: Número aleatório entre 1000 e 9999

## Como Executar

Para compilar e executar o programa, você precisa ter o Glasgow Haskell Compiler (GHC) instalado:

```bash
# Instale o GHC se ainda não tiver
sudo apt install ghc

# Compile o programa
ghc Main.hs

# Execute o programa
./Main
```

## Exemplo de Uso

```
Digite seu texto (pressione Ctrl+D para finalizar):
Esta é uma linha de exemplo
E esta é outra linha
Conteúdo salvo no arquivo: entrada_20231030_143022_4587.txt
```

O conteúdo será salvo no arquivo gerado (no exemplo acima, `entrada_20231030_143022_4587.txt`).

## Código Fonte

O código faz uso dos seguintes módulos:
- `System.Random`: Para gerar números aleatórios
- `System.IO`: Para operações de entrada/saída
- `Data.Time`: Para obter e formatar o timestamp
- `Control.Monad`: Utilitários para computações monádicas