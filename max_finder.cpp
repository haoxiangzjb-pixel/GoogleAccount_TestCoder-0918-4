#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

int main() {
    // Define an array of numbers
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 4, 6};
    
    // Find the maximum element
    int max_num = *std::max_element(numbers.begin(), numbers.end());
    
    // Generate a random filename
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1000, 9999);
    int random_num = dis(gen);
    std::string filename = "result_" + std::to_string(random_num) + ".txt";
    
    // Write the maximum number to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum number in the array: " << max_num << std::endl;
        file.close();
        std::cout << "Maximum number " << max_num << " has been written to " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file " << filename << std::endl;
        return 1;
    }
    
    return 0;
}