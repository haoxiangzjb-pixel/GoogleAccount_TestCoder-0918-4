open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    (sum, average, max, min, squared)

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let (sum, average, max, min, squared) = processNumbers numbers

// Create a random filename
let random = Random()
let randomFileName = sprintf "processed_numbers_%d.txt" (random.Next(10000, 99999))

// Prepare the output content
let outputContent = 
    sprintf "Original numbers: %A\nSum: %d\nAverage: %.2f\nMax: %d\nMin: %d\nSquared: %A\n" numbers sum average max min squared

// Write the results to the file
File.WriteAllText(randomFileName, outputContent)

printfn "Processed numbers saved to file: %s" randomFileName
printfn "%s" outputContent