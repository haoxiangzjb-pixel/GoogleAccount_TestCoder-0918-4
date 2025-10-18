// F# program to process a list of numbers with various operations

// Function to calculate sum of elements
let sumOfList lst = List.sum lst

// Function to calculate product of elements
let productOfList lst = 
    match lst with
    | [] -> 0
    | _ -> List.fold (*) 1 lst

// Function to get squares of all numbers
let squareAll lst = List.map (fun x -> x * x) lst

// Function to get only positive numbers
let positiveOnly lst = List.filter (fun x -> x > 0) lst

// Function to calculate the range (max - min)
let rangeOfList lst = 
    if List.isEmpty lst then 0
    else List.max lst - List.min lst

// Function to count elements
let countElements lst = List.length lst

// Function to process and display results
let processNumberList numbers = 
    printfn "Processing list: %A" numbers
    printfn "Sum: %d" (sumOfList numbers)
    printfn "Product: %d" (productOfList numbers)
    printfn "Squares: %A" (squareAll numbers)
    printfn "Positive numbers only: %A" (positiveOnly numbers)
    printfn "Range (max - min): %d" (rangeOfList numbers)
    printfn "Count of elements: %d" (countElements numbers)
    printfn "---"

// Example lists to process
let exampleList1 = [1; 2; 3; 4; 5]
processNumberList exampleList1

let exampleList2 = [10; -5; 8; -3; 12; 7]
processNumberList exampleList2

let exampleList3 = [2; 4; 6; 8]
processNumberList exampleList3

let exampleList4 = [-10; -5; -1]
processNumberList exampleList4