package main

import (
	"fmt"
	"math/rand"
	"os"
	"strings"
	"time"
)

func producer(ch chan<- string, count int) {
	defer close(ch)
	
	for i := 1; i <= count; i++ {
		// Generate some data
		data := fmt.Sprintf("Data item %d generated at %v\n", i, time.Now())
		
		// Send data through the channel
		ch <- data
		
		// Small delay to simulate work
		time.Sleep(time.Millisecond * 100)
	}
}

func consumer(ch <-chan string, done chan<- bool) {
	var content strings.Builder
	
	// Receive all data from the channel
	for data := range ch {
		content.WriteString(data)
	}
	
	// Generate a random filename
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("random_output_%d.txt", rand.Intn(1000000))
	
	// Write content to the file
	err := os.WriteFile(filename, []byte(content.String()), 0644)
	if err != nil {
		fmt.Printf("Error writing to file: %v\n", err)
		done <- false
		return
	}
	
	fmt.Printf("Data successfully saved to file: %s\n", filename)
	done <- true
}

func main() {
	// Create channels
	dataChannel := make(chan string, 5) // Buffered channel
	doneChannel := make(chan bool)
	
	// Start producer and consumer goroutines
	go producer(dataChannel, 10)
	go consumer(dataChannel, doneChannel)
	
	// Wait for the consumer to finish
	success := <-doneChannel
	if success {
		fmt.Println("Program completed successfully!")
	} else {
		fmt.Println("Program encountered an error!")
	}
}