// F# program to process a list of numbers

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 11; 12; 13; 14; 15]

// Function to filter even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers

// Function to square each number
let squaredNumbers = List.map (fun x -> x * x) numbers

// Function to calculate sum
let sum = List.sum numbers

// Function to calculate average
let average = List.average (List.map float numbers)

// Function to find maximum value
let max = List.max numbers

// Function to find minimum value
let min = List.min numbers

// Function to calculate sum of squares
let sumOfSquares = List.sum (List.map (fun x -> x * x) numbers)

// Display results
printfn "Original numbers: %A" numbers
printfn "Even numbers: %A" evenNumbers
printfn "Squared numbers: %A" squaredNumbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Maximum: %d" max
printfn "Minimum: %d" min
printfn "Sum of squares: %d" sumOfSquares

// Filter numbers greater than 5
let greaterThanFive = List.filter (fun x -> x > 5) numbers
printfn "Numbers greater than 5: %A" greaterThanFive

// Count odd numbers
let oddCount = numbers |> List.filter (fun x -> x % 2 <> 0) |> List.length
printfn "Count of odd numbers: %d" oddCount