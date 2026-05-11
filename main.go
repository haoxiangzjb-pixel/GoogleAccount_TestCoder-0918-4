package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func worker(id int, ch chan string, done chan bool) {
	for msg := range ch {
		fmt.Printf("Worker %d received: %s\n", id, msg)
		time.Sleep(100 * time.Millisecond)
	}
	done <- true
}

func main() {
	rand.Seed(time.Now().UnixNano())

	// Criar canal para comunicação entre goroutines
	ch := make(chan string)
	done := make(chan bool)

	// Iniciar workers
	numWorkers := 3
	for i := 1; i <= numWorkers; i++ {
		go worker(i, ch, done)
	}

	// Enviar mensagens através do canal
	messages := []string{
		"Hello from goroutine 1",
		"Hello from goroutine 2",
		"Hello from goroutine 3",
		"Processing data...",
		"Task completed!",
	}

	for _, msg := range messages {
		ch <- msg
	}

	// Fechar canal e aguardar workers terminarem
	close(ch)
	for i := 0; i < numWorkers; i++ {
		<-done
	}

	// Gerar nome aleatório para o arquivo
	fileName := fmt.Sprintf("output_%d.txt", rand.Intn(10000))

	// Escrever conteúdo no arquivo
	content := "Dados processados pelas goroutines\n" +
		"Comunicação via canal Go\n" +
		fmt.Sprintf("Arquivo gerado: %s\n", fileName)

	err := os.WriteFile(fileName, []byte(content), 0644)
	if err != nil {
		fmt.Printf("Erro ao escrever arquivo: %v\n", err)
		return
	}

	fmt.Printf("Arquivo salvo com sucesso: %s\n", fileName)
}
