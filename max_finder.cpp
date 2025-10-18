#include <iostream>
#include <vector>
#include <algorithm>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// Function to generate a random filename
std::string generateRandomFilename() {
    std::string filename = "max_result_";
    
    // Use current time as seed for random number generation
    std::srand(static_cast<unsigned int>(std::time(nullptr)));
    
    // Generate a random number to append to the filename
    int randomNum = std::rand() % 10000;
    
    filename += std::to_string(randomNum);
    filename += ".txt";
    
    return filename;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5, 4, 6};
    
    // Find the maximum element
    if (arr.empty()) {
        std::cout << "Array is empty!" << std::endl;
        return 1;
    }
    
    int maxElement = *std::max_element(arr.begin(), arr.end());
    
    // Generate a random filename
    std::string filename = generateRandomFilename();
    
    // Write the maximum element to the file
    std::ofstream outFile(filename);
    if (outFile.is_open()) {
        outFile << "Maximum element in the array: " << maxElement << std::endl;
        outFile.close();
        std::cout << "Maximum element " << maxElement << " saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file for writing: " << filename << std::endl;
        return 1;
    }
    
    return 0;
}