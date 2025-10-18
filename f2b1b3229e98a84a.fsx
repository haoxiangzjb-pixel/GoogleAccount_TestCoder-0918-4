// F# program to process a list of numbers
open System

// Function to process a list of numbers in various ways
let processNumbers (numbers: int list) =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
    let oddNumbers = List.filter (fun x -> x % 2 <> 0) numbers
    let squaredNumbers = List.map (fun x -> x * x) numbers
    let maxNumber = List.max numbers
    let minNumber = List.min numbers
    
    // Return a tuple with all the results
    (sum, average, evenNumbers, oddNumbers, squaredNumbers, maxNumber, minNumber)

// Example usage with a sample list
let sampleNumbers = [5; 12; 8; 3; 19; 7; 14; 2; 11; 6]
let (sum, avg, evens, odds, squares, maxVal, minVal) = processNumbers sampleNumbers

printfn "Processing the list: %A" sampleNumbers
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Even numbers: %A" evens
printfn "Odd numbers: %A" odds
printfn "Squared numbers: %A" squares
printfn "Maximum value: %d" maxVal
printfn "Minimum value: %d" minVal

// Additional processing: filter numbers greater than average
let aboveAverage = List.filter (fun x -> float x > avg) sampleNumbers
printfn "Numbers above average: %A" aboveAverage