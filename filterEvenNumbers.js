// Function to filter even numbers from an array and save to a random named file
function filterEvenNumbersAndSave(inputArray) {
    // Filter even numbers from the input array
    const evenNumbers = inputArray.filter(num => num % 2 === 0);
    
    // Generate a random filename
    const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    
    // Convert the array to JSON format
    const jsonData = JSON.stringify(evenNumbers, null, 2);
    
    // Write the JSON data to the file
    const fs = require('fs');
    fs.writeFileSync(randomFileName, jsonData);
    
    console.log(`Even numbers filtered and saved to: ${randomFileName}`);
    console.log(`Filtered even numbers:`, evenNumbers);
    
    return { evenNumbers, fileName: randomFileName };
}

// Example usage
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
filterEvenNumbersAndSave(sampleArray);

module.exports = { filterEvenNumbersAndSave };