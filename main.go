package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan int, count int) {
	defer close(ch) // Fecha o canal quando a função terminar
	
	for i := 1; i <= count; i++ {
		ch <- i // Envia o valor para o canal
		fmt.Printf("Enviado: %d\n", i)
		time.Sleep(time.Millisecond * 500) // Pequeno atraso para demonstrar concorrência
	}
}

func consumer(ch chan int, results chan string) {
	defer close(results) // Fecha o canal de resultados quando a função terminar
	
	var received []int
	for value := range ch { // Lê todos os valores do canal até ele ser fechado
		fmt.Printf("Recebido: %d\n", value)
		received = append(received, value)
	}
	
	// Converte os resultados para string
	resultStr := fmt.Sprintf("Valores recebidos: %v\nTotal: %d\n", received, len(received))
	results <- resultStr
}

func main() {
	// Canal para comunicação entre goroutines
	dataChannel := make(chan int, 2) // Bufferizado com capacidade 2
	resultsChannel := make(chan string)
	
	// Inicia as goroutines
	go producer(dataChannel, 5)
	go consumer(dataChannel, resultsChannel)
	
	// Gera um nome de arquivo aleatório
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("resultado_%d.txt", rand.Intn(10000))
	
	// Recebe o resultado do canal
	result := <-resultsChannel
	
	// Salva no arquivo
	err := os.WriteFile(filename, []byte(result), 0644)
	if err != nil {
		fmt.Printf("Erro ao escrever arquivo: %v\n", err)
		return
	}
	
	fmt.Printf("Resultado salvo no arquivo: %s\n", filename)
	fmt.Printf("Conteúdo:\n%s", result)
}