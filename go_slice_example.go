package main

import "fmt"

func main() {
	// Crear un slice vacío
	mySlice := []string{}

	// Agregar elementos al slice
	mySlice = append(mySlice, "elemento1")
	mySlice = append(mySlice, "elemento2")
	mySlice = append(mySlice, "elemento3")

	// Imprimir el slice resultante
	fmt.Println("Slice después de agregar elementos:", mySlice)

	// Ejemplo con números
	numbers := []int{1, 2, 3}
	numbers = append(numbers, 4, 5, 6)
	fmt.Println("Slice de números después de agregar elementos:", numbers)

	// Agregar elementos de otro slice
	moreNumbers := []int{7, 8, 9}
	numbers = append(numbers, moreNumbers...)
	fmt.Println("Slice de números después de agregar otro slice:", numbers)
}