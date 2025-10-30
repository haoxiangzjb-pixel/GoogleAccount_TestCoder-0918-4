# Armazenar Dados em Array VBA e Salvar com Nome Aleatório

Este projeto contém um script VBA que demonstra como:

1. Armazenar dados de uma planilha em um array
2. Salvar esses dados em um novo arquivo Excel com um nome aleatório

## Arquivos do Projeto

- `ArmazenarDadosArray.bas`: Código VBA com a macro que realiza as operações
- `dados_exemplo.csv`: Arquivo CSV com dados de exemplo para teste
- `README.md`: Este arquivo explicativo

## Como Usar

1. Abra o Excel e pressione `ALT + F11` para acessar o Editor do VBA
2. Vá para `Inserir > Módulo` 
3. Copie e cole o conteúdo do arquivo `ArmazenarDadosArray.bas` no módulo
4. Importe os dados de exemplo para uma planilha do Excel (você pode copiar os dados do `dados_exemplo.csv`)
5. Execute a macro `ArmazenarDadosEmArrayESalvar`

## Funcionalidades do Código

- O código detecta automaticamente o intervalo de dados na planilha ativa
- Armazena todos os dados em um array bidimensional
- Gera um nome de arquivo aleatório baseado na data/hora atual e em um número aleatório
- Cria um novo arquivo Excel com os dados armazenados no array
- Exibe uma mensagem confirmando o nome do arquivo salvo

O nome do arquivo gerado seguirá o formato: `Dados_DDMMYYYY_HHMMSS_RRRR.xlsx`, onde:
- DDMMYYYY é a data atual (dia, mês, ano)
- HHMMSS é a hora atual (hora, minuto, segundo)
- RRRR é um número aleatório entre 0 e 9999