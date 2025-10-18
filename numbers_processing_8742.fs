// Программа на F# для обработки списка чисел
open System

// Функция для фильтрации четных чисел
let filterEvenNumbers lst = 
    lst |> List.filter (fun x -> x % 2 = 0)

// Функция для вычисления суммы чисел
let calculateSum lst = 
    lst |> List.sum

// Функция для нахождения максимального значения
let findMax lst = 
    match lst with
    | [] -> None
    | _ -> Some (lst |> List.max)

// Основная функция
let main() =
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    
    printfn "Исходный список: %A" numbers
    
    let evenNumbers = filterEvenNumbers numbers
    printfn "Четные числа: %A" evenNumbers
    
    let sum = calculateSum numbers
    printfn "Сумма всех чисел: %d" sum
    
    let max = findMax numbers
    match max with
    | Some value -> printfn "Максимальное значение: %d" value
    | None -> printfn "Список пуст"
    
    0

// Вызов основной функции
main()