#include <iostream>
#include <vector>
#include <algorithm> // for std::max_element

int main() {
    // Example array
    std::vector<int> array = {3, 7, 2, 9, 1};

    if (array.empty()) {
        std::cout << "Array is empty." << std::endl;
        return 1;
    }

    // Find the maximum element
    auto max_it = std::max_element(array.begin(), array.end());

    std::cout << "Maximum element is: " << *max_it << std::endl;

    return 0;
}