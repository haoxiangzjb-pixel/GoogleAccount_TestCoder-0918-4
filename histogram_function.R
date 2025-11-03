# Função em R que gera um histograma e salva em um arquivo com nome aleatório
generate_and_save_histogram <- function(data = NULL, n_points = 100, title = "Histograma", xlab = "Valores", ylab = "Frequência", output_dir = ".") {
  # Se não for fornecido nenhum conjunto de dados, gerar dados aleatórios
  if (is.null(data)) {
    data <- rnorm(n_points, mean = 50, sd = 15)  # Gerando dados normais aleatórios
  }
  
  # Gerar um nome de arquivo aleatório
  random_string <- paste(sample(c(letters, 0:9), 10, replace = TRUE), collapse = "")
  filename <- paste0(output_dir, "/histogram_", random_string, ".png")
  
  # Salvar o histograma em um arquivo PNG
  png(filename, width = 800, height = 600)
  
  # Criar o histograma
  hist(data, 
       main = title, 
       xlab = xlab, 
       ylab = ylab,
       col = "lightblue", 
       border = "black")
  
  # Fechar o dispositivo gráfico
  dev.off()
  
  # Retornar o nome do arquivo salvo
  cat("Histograma salvo em:", filename, "\n")
  return(filename)
}

# Exemplo de uso:
# generate_and_save_histogram()  # Usando dados aleatórios
# generate_and_save_histogram(rnorm(200), title = "Meu Histograma", xlab = "X", ylab = "Y")