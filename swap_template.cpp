#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 999999);
    
    std::stringstream ss;
    ss << "swap_result_" << dis(gen) << extension;
    return ss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapResultToFile(T& a, T& b, const std::string& filename) {
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Results saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

// 模板函数：交换两个变量的值并保存到随机命名的文件中
template<typename T>
void swapAndSave(T& a, T& b) {
    swapValues(a, b);
    std::string filename = generateRandomFileName();
    saveSwapResultToFile(a, b, filename);
}

int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    swapAndSave(x, y);
    std::cout << "After swap function - x: " << x << ", y: " << y << std::endl;
    
    std::cout << std::endl;
    
    // 测试字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    swapAndSave(str1, str2);
    std::cout << "After swap function - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    std::cout << std::endl;
    
    // 测试浮点数交换
    double d1 = 3.14, d2 = 6.28;
    std::cout << "Before swap - d1: " << d1 << ", d2: " << d2 << std::endl;
    swapAndSave(d1, d2);
    std::cout << "After swap function - d1: " << d1 << ", d2: " << d2 << std::endl;
    
    return 0;
}