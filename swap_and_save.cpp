#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "file_" << dis(gen) << extension;
    return oss.str();
}

// 模板函数：交换两个变量的值并将它们保存到随机命名的文件中
template<typename T>
void swap_and_save(T& a, T& b, const std::string& extension = ".txt") {
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(extension);
    
    // 将交换后的值保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:" << std::endl;
        file << "First value: " << a << std::endl;
        file << "Second value: " << b << std::endl;
        file.close();
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 演示程序
int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    swap_and_save(x, y);
    std::cout << "After swap function - x: " << x << ", y: " << y << std::endl;
    
    std::cout << std::endl;
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    swap_and_save(a, b, ".dat");
    std::cout << "After swap function - a: " << a << ", b: " << b << std::endl;
    
    std::cout << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    swap_and_save(str1, str2, ".log");
    std::cout << "After swap function - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    return 0;
}