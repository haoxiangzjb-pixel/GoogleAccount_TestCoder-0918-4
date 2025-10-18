-- Функция для объединения двух списков
concatLists :: [a] -> [a] -> [a]
concatLists xs ys = xs ++ ys

-- Альтернативная реализация с использованием рекурсии
concatListsRecursive :: [a] -> [a] -> [a]
concatListsRecursive [] ys = ys
concatListsRecursive (x:xs) ys = x : concatListsRecursive xs ys

-- Пример использования
main :: IO ()
main = do
    let list1 = [1, 2, 3]
    let list2 = [4, 5, 6]
    print $ concatLists list1 list2
    print $ concatListsRecursive list1 list2