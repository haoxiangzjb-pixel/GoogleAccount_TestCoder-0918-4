// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number' || !Number.isInteger(num)) {
            throw new Error('Array must contain only integers');
        }
        return num % 2 === 0;
    });
}

// Function to generate a random filename
function generateRandomFilename(extension = 'js') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + '.' + extension;
}

// Function to save the filtered even numbers to a randomly named file
function saveEvenNumbersToFile(arr, outputDir = '/workspace') {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFilename = generateRandomFilename('json');
    const filePath = outputDir + '/' + randomFilename;
    
    const fs = require('fs');
    
    // Create object to save
    const dataToSave = {
        originalArray: arr,
        evenNumbers: evenNumbers,
        timestamp: new Date().toISOString()
    };
    
    fs.writeFileSync(filePath, JSON.stringify(dataToSave, null, 2));
    
    console.log(`Filtered even numbers saved to: ${filePath}`);
    console.log(`Even numbers: [${evenNumbers.join(', ')}]`);
    
    return filePath;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('Original array:', numbers);

const evenNumbers = filterEvenNumbers(numbers);
console.log('Even numbers:', evenNumbers);

// Save to random file
saveEvenNumbersToFile(numbers);

// Export functions for use in other modules
module.exports = {
    filterEvenNumbers,
    saveEvenNumbersToFile,
    generateRandomFilename
};