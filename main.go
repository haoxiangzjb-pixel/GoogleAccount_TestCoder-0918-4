package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan int) {
	// Simula a produção de números aleatórios
	for i := 0; i < 10; i++ {
		ch <- rand.Intn(100) // Envia um número aleatório para o canal
		time.Sleep(time.Millisecond * 100) // Pequena pausa para simular processamento
	}
	close(ch) // Fecha o canal quando terminar
}

func consumer(ch chan int, filename string) {
	// Lê os dados do canal e os escreve no arquivo
	file, err := os.Create(filename)
	if err != nil {
		fmt.Printf("Erro ao criar arquivo: %v\n", err)
		return
	}
	defer file.Close()

	for value := range ch { // Lê todos os valores do canal até ele ser fechado
		fmt.Printf("Recebido: %d\n", value)
		_, err := file.WriteString(fmt.Sprintf("%d\n", value))
		if err != nil {
			fmt.Printf("Erro ao escrever no arquivo: %v\n", err)
			return
		}
	}
	
	fmt.Printf("Dados salvos no arquivo: %s\n", filename)
}

func main() {
	// Inicializa o gerador de números aleatórios
	rand.Seed(time.Now().UnixNano())

	// Cria um canal para comunicação entre goroutines
	ch := make(chan int)

	// Gera um nome de arquivo aleatório
	filename := fmt.Sprintf("dados_%d.txt", rand.Intn(10000))

	// Inicia as goroutines
	go producer(ch)
	go consumer(ch, filename)

	// Espera um pouco para garantir que as goroutines terminem
	time.Sleep(time.Second * 2)
}