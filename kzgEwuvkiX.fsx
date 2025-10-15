// F# Program to process a list of numbers
open System

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Function to calculate sum
let sum = List.sum numbers

// Function to calculate average
let average = 
    if List.isEmpty numbers then 0.0
    else (float (List.sum numbers)) / (float (List.length numbers))

// Function to find even numbers
let evens = List.filter (fun x -> x % 2 = 0) numbers

// Function to find odd numbers
let odds = List.filter (fun x -> x % 2 <> 0) numbers

// Function to square each number
let squares = List.map (fun x -> x * x) numbers

// Print results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Even numbers: %A" evens
printfn "Odd numbers: %A" odds
printfn "Squares: %A" squares

// Additional processing: find maximum and minimum
let maxVal = List.max numbers
let minVal = List.min numbers
printfn "Maximum: %d" maxVal
printfn "Minimum: %d" minVal