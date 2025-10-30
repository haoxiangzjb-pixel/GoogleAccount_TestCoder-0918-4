package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func main() {
	// Cria um canal para comunicação entre goroutines
	ch := make(chan string)

	// Goroutine que envia dados para o canal
	go func() {
		for i := 1; i <= 5; i++ {
			message := fmt.Sprintf("Mensagem %d de goroutine", i)
			ch <- message
			time.Sleep(100 * time.Millisecond) // Pequeno delay para demonstração
		}
		close(ch) // Fecha o canal quando terminar
	}()

	// Coleta as mensagens do canal
	var messages []string
	for msg := range ch {
		messages = append(messages, msg)
	}

	// Gera um nome de arquivo aleatório
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("output_%d.txt", rand.Intn(10000))

	// Escreve as mensagens em um arquivo
	file, err := os.Create(filename)
	if err != nil {
		fmt.Printf("Erro ao criar arquivo: %v\n", err)
		return
	}
	defer file.Close()

	for _, msg := range messages {
		_, err := file.WriteString(msg + "\n")
		if err != nil {
			fmt.Printf("Erro ao escrever no arquivo: %v\n", err)
			return
		}
	}

	fmt.Printf("Dados salvos no arquivo: %s\n", filename)
}