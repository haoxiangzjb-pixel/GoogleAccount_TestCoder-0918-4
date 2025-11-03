# Exemplo de uso da função generate_and_save_histogram

# Carregar a função
source('histogram_function.R')

# Exemplo 1: Usando dados aleatórios padrão
cat("Exemplo 1: Histograma com dados aleatórios padrão\n")
filename1 <- generate_and_save_histogram()
cat("Arquivo salvo:", filename1, "\n\n")

# Exemplo 2: Usando dados personalizados
cat("Exemplo 2: Histograma com dados personalizados\n")
dados_personalizados <- rnorm(200, mean = 100, sd = 25)
filename2 <- generate_and_save_histogram(data = dados_personalizados, 
                                        title = "Histograma Personalizado", 
                                        xlab = "Valores", 
                                        ylab = "Frequência")
cat("Arquivo salvo:", filename2, "\n\n")

# Exemplo 3: Especificando o número de pontos
cat("Exemplo 3: Histograma com 500 pontos\n")
filename3 <- generate_and_save_histogram(n_points = 500, 
                                        title = "Histograma com 500 pontos", 
                                        xlab = "X", 
                                        ylab = "Y")
cat("Arquivo salvo:", filename3, "\n\n")

cat("Todos os histogramas foram gerados com sucesso!\n")