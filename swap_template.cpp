#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    // 使用当前时间作为随机种子
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    // 创建包含时间戳和随机数的文件名
    std::time_t now = std::time(0);
    std::string filename = "swap_data_" + std::to_string(now) + "_" + std::to_string(dis(gen)) + extension;
    
    return filename;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_to_random_file(const T& a, const T& b, const std::string& variable_name_a = "a", const std::string& variable_name_b = "b") {
    std::string filename = generate_random_filename(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "交换后的变量值:\n";
        file << variable_name_a << " = " << a << "\n";
        file << variable_name_b << " = " << b << "\n";
        file.close();
        
        std::cout << "数据已保存到文件: " << filename << std::endl;
    } else {
        std::cerr << "无法创建文件: " << filename << std::endl;
    }
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    
    swap_values(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;
    
    // 保存到随机命名的文件
    save_to_random_file(x, y, "x", "y");
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\n交换前: a = " << a << ", b = " << b << std::endl;
    
    swap_values(a, b);
    std::cout << "交换后: a = " << a << ", b = " << b << std::endl;
    
    // 保存到随机命名的文件
    save_to_random_file(a, b, "a", "b");
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\n交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    swap_values(str1, str2);
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    // 保存到随机命名的文件
    save_to_random_file(str1, str2, "str1", "str2");
    
    return 0;
}