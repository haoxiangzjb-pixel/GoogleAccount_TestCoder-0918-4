open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let fileName = 
        [|1..10|] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String
    sprintf "%s%s" fileName extension

// Function to process a list of numbers (example: square each number and filter even results)
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x % 2 = 0)  // Keep only even results
    |> List.sort  // Sort the results

// Main program
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

let processedNumbers = processNumbers numbers

printfn "Original numbers: %A" numbers
printfn "Processed numbers: %A" processedNumbers

// Generate a random filename with .txt extension
let fileName = generateRandomFileName ".txt"

// Save the processed numbers to the file
let content = sprintf "Original numbers: %A\nProcessed numbers: %A" numbers processedNumbers
File.WriteAllText(fileName, content)

printfn "Results saved to file: %s" fileName