# Módulos VBA para Armazenar Dados de Planilha em Array e Salvar em Arquivo com Nome Aleatório

Este projeto contém módulos VBA que demonstram como:

1. Carregar dados de uma planilha Excel para um array
2. Salvar esses dados em um arquivo com nome aleatório

## Arquivos incluídos

- `SaveSheetData.bas`: Módulo VBA que carrega dados em um array e salva em um arquivo CSV com nome aleatório
- `SaveSheetDataModule.bas`: Versão alternativa com funcionalidades adicionais
- `exemplo_dados.csv`: Arquivo de exemplo com dados para testar as macros

## Como usar

1. Abra o Excel e pressione `ALT + F11` para abrir o editor VBA
2. Vá para `Inserir > Módulo`
3. Copie e cole o código de um dos arquivos `.bas`
4. Execute a macro `SaveSheetDataToArrayAndFile` ou `SaveSheetDataWithRandomName`

## Funcionalidades

- Leitura automática de dados da planilha ativa
- Armazenamento em array VBA
- Geração de nome de arquivo aleatório com timestamp
- Exportação para CSV ou TXT
- Mensagem de confirmação com localização do arquivo

## Observações

- O nome do arquivo gerado inclui data/hora e número aleatório para garantir unicidade
- Os arquivos são salvos no diretório temporário do sistema ou no mesmo diretório da workbook
- O código inclui tratamento de erros para situações onde a planilha não pode ser acessada