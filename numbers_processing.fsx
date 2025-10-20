// F# Program for Processing a List of Numbers

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; -5; 15; 20]

// Function to calculate sum of numbers
let sumOfNumbers lst = 
    lst |> List.sum

// Function to calculate average of numbers
let averageOfNumbers lst =
    match lst with
    | [] -> 0.0
    | _ -> float (List.sum lst) / float (List.length lst)

// Function to filter positive numbers
let positiveNumbers lst =
    lst |> List.filter (fun x -> x > 0)

// Function to find maximum value
let maxValue lst =
    match lst with
    | [] -> None
    | _ -> Some (List.max lst)

// Function to find minimum value
let minValue lst =
    match lst with
    | [] -> None
    | _ -> Some (List.min lst)

// Function to square each number
let squareNumbers lst =
    lst |> List.map (fun x -> x * x)

// Main processing
let processNumbers numbersList =
    printfn "Original list: %A" numbersList
    printfn "Sum: %d" (sumOfNumbers numbersList)
    printfn "Average: %.2f" (averageOfNumbers numbersList)
    printfn "Positive numbers: %A" (positiveNumbers numbersList)
    printfn "Maximum value: %A" (maxValue numbersList)
    printfn "Minimum value: %A" (minValue numbersList)
    printfn "Squared numbers: %A" (squareNumbers numbersList)

// Execute the processing
processNumbers numbers

printfn "\nProgram completed successfully!"