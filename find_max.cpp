#include <iostream>
#include <fstream>
#include <algorithm>
#include <ctime>
#include <cstdlib>

int main() {
    // Инициализируем массив чисел
    int arr[] = {3, 7, 2, 9, 1, 8, 4};
    int n = sizeof(arr) / sizeof(arr[0]);

    // Находим максимальное значение в массиве
    int max_val = *std::max_element(arr, arr + n);

    // Генерируем случайное имя файла
    std::string filename = "result_" + std::to_string(std::time(0)) + "_" + std::to_string(std::rand()) + ".txt";

    // Открываем файл для записи
    std::ofstream file(filename);
    if (file.is_open()) {
        file << max_val << std::endl;
        file.close();
        std::cout << "Максимальное значение " << max_val << " сохранено в файл " << filename << std::endl;
    } else {
        std::cerr << "Не удалось создать файл!" << std::endl;
        return 1;
    }

    return 0;
}