// F# program to process a list of numbers

// Function to calculate the sum of a list
let sumList lst = List.sum lst

// Function to calculate the average of a list
let averageList lst = 
    if List.isEmpty lst then 0.0
    else 
        let sum = List.sum lst
        float sum / float (List.length lst)

// Function to find the minimum value in a list
let minList lst = 
    if List.isEmpty lst then None
    else Some (List.min lst)

// Function to find the maximum value in a list
let maxList lst = 
    if List.isEmpty lst then None
    else Some (List.max lst)

// Function to filter even numbers
let filterEven lst = List.filter (fun x -> x % 2 = 0) lst

// Function to filter odd numbers
let filterOdd lst = List.filter (fun x -> x % 2 <> 0) lst

// Main processing function
let processNumbers numbers = 
    printfn "Original list: %A" numbers
    printfn "Sum: %d" (sumList numbers)
    printfn "Average: %.2f" (averageList numbers)
    
    match minList numbers with
    | Some minVal -> printfn "Minimum: %d" minVal
    | None -> printfn "Minimum: No values in list"
    
    match maxList numbers with
    | Some maxVal -> printfn "Maximum: %d" maxVal
    | None -> printfn "Maximum: No values in list"
    
    printfn "Even numbers: %A" (filterEven numbers)
    printfn "Odd numbers: %A" (filterOdd numbers)
    printfn ""

// Example usage
let sampleNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25]
processNumbers sampleNumbers

let moreNumbers = [42; 17; 88; 3; 91; 14; 56]
processNumbers moreNumbers

let negativeNumbers = [-5; -10; -3; 7; 12; -1]
processNumbers negativeNumbers