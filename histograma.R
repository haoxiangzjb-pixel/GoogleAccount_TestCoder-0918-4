# Função para gerar histograma e salvar com nome aleatório
gerar_histograma <- function(dados = NULL, nome_arquivo = NULL) {
  # Se nenhum dado for fornecido, gera dados aleatórios
  if (is.null(dados)) {
    dados <- rnorm(1000, mean = 50, sd = 10)
  }
  
  # Gera nome aleatório se não for fornecido
  if (is.null(nome_arquivo)) {
    nome_aleatorio <- paste0("histograma_", sample(10000:99999, 1), ".png")
    nome_arquivo <- nome_aleatorio
  }
  
  # Cria o histograma e salva em arquivo
  png(nome_arquivo, width = 800, height = 600)
  hist(dados,
       main = "Histograma",
       xlab = "Valores",
       col = "steelblue",
       border = "white")
  dev.off()
  
  cat("Histograma salvo como:", nome_arquivo, "\n")
  
  return(nome_arquivo)
}

# Exemplo de uso:
# gerar_histograma()
# gerar_histograma(dados = c(1:100))
# gerar_histograma(nome_arquivo = "meu_histograma.png")
